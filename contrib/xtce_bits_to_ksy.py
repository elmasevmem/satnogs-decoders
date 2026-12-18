#!/usr/bin/env python3
"""
Generate a Kaitai Struct definition for a USLP / CCSDS Space Packet downlink
from the YAMCS XTCE files of a mission whose telemetry is bit-packed.

The parameters of a packet follow each other bit after bit, as YAMCS reads
them: nothing is aligned to a byte unless the XTCE says so. Values that start
on a byte boundary use the native Kaitai types (u4, f4, ...); values that do
not are read as bit fields, and floats among them are rebuilt from their
IEEE 754 bits by a value instance of the same name. Kaitai aligns to a byte
before every user type, so aggregates are read in line, member by member.

Usage:
    xtce_bits_to_ksy.py --id phasmalamarr --title "..." \
        --source "<where the XTCE comes from>" --scid 0x446B --scid 0x446C \
        COMMS.xml MISSION.xml > ksy/phasmalamarr.ksy

The id has no underscores: satnogsdecoders finds the decoder class from the
file name with str.capitalize(), which only matches single-word ids.

Every XTCE file given is read in order; a later file may refer to the types
and containers of an earlier one (as /SpaceSystem/name references). Packets
are the concrete containers based on telemetry_packet with an APID
restriction. Needs PyYAML.
"""

import argparse
import copy
import re
import sys
import xml.etree.ElementTree as ET

import yaml

NS = '{http://www.omg.org/spec/XTCE/20180204}'
PACKET_HEADER_BITS = 48
ROOT_CONTAINER = 'telemetry_packet'


def local(tag):
    return tag.split('}', 1)[1]


def ref_name(ref):
    """Last element of an XTCE reference such as /SYS/type or a/b."""
    return ref.rsplit('/', 1)[-1]


def ident(name):
    """A Kaitai identifier: lower case, [a-z][a-z0-9_]*."""
    out = re.sub(r'[^a-z0-9_]+', '_', name.strip().lower()).strip('_')
    out = re.sub(r'_+', '_', out)
    if not out or not out[0].isalpha():
        out = 'n_' + out
    return out


class Xtce:
    """Types, parameters and containers of all files, by name."""

    def __init__(self, files):
        self.types = {}
        self.params = {}
        self.containers = {}
        for path in files:
            root = ET.parse(path).getroot()
            tm = root.find(NS + 'TelemetryMetaData')
            for elem in tm.find(NS + 'ParameterTypeSet'):
                self.types[elem.get('name')] = elem
            for elem in tm.find(NS + 'ParameterSet'):
                self.params[elem.get('name')] = elem
            for elem in tm.find(NS + 'ContainerSet'):
                self.containers[elem.get('name')] = elem

    def apid_containers(self):
        """(apid, container) for each concrete telemetry packet."""
        found = []
        for name, cont in self.containers.items():
            if cont.get('abstract') == 'true':
                continue
            base = cont.find(NS + 'BaseContainer')
            if base is None or ref_name(
                    base.get('containerRef')) != ROOT_CONTAINER:
                continue
            apid = None
            for comp in base.iter(NS + 'Comparison'):
                if comp.get('parameterRef').endswith('ccsds_packet_id/apid'):
                    apid = int(comp.get('value'))
            if apid is not None:
                found.append((apid, name, cont))
        return sorted(found)


def encoding(elem):
    for child in elem.iter():
        if local(child.tag).endswith('DataEncoding'):
            return child
    raise ValueError(f'no data encoding in {elem.get("name")}')


def float_expr(raw, bits):
    """Kaitai expression for the IEEE 754 value whose bits are in `raw`.

    Zero and subnormal numbers give 0.0; infinities and NaN are not told
    apart from large numbers.
    """
    if bits == 32:
        ebits, fbits = 8, 23
    elif bits == 64:
        ebits, fbits = 11, 52
    else:
        raise ValueError(f'{raw}: float of {bits} bits')
    bias = (1 << (ebits - 1)) - 1
    sign = f'({raw} >> {bits - 1})'
    exp = f'(({raw} >> {fbits}) & {(1 << ebits) - 1})'
    mant = f'(1.0 + ({raw} & {(1 << fbits) - 1}) / {float(1 << fbits)})'
    return (f'({sign} == 1 ? -1.0 : 1.0) * ({exp} == 0 ? 0.0 : '
            f'({exp} >= {bias} ? {mant} * (1 << ({exp} - {bias})) : '
            f'{mant} / (1 << ({bias} - {exp}))))')


class Generator:

    def __init__(self, xtce):
        self.x = xtce
        self.types = {}
        self.enums = {}

    # --- enumerations -------------------------------------------------

    def enum_for(self, tname, elem, bits):
        name = ident(tname)
        if name in self.enums:
            return name
        values = {}
        used = set()
        for item in elem.iter(NS + 'Enumeration'):
            value = int(item.get('value'))
            if value < 0:
                value += 1 << bits
            label = ident(item.get('label'))
            if label in used:
                label = f'{label}_{value}'
            used.add(label)
            values[value] = label
        self.enums[name] = values
        return name

    # --- one parameter or member ---------------------------------------

    def field(self, fid, tname, phase, doc, siblings, parts=None, last=None):
        """
        Kaitai attribute(s) for a value of XTCE type `tname` read at bit
        `phase` (0-7) of a byte, or None when unknown.

        `parts` are the words of the value's `:field` name so far and
        `last` the name of the parameter or member it belongs to.

        Returns (seq entries, instances, leaves, size in bits or None,
        phase after).  A leaf is (attribute, name parts, kind), kind being
        'value' or 'bytes'.
        """
        parts = parts or (fid, )
        last = last or fid
        elem = self.x.types[tname]
        kind = local(elem.tag)
        entry = {'id': fid}
        instances = {}
        if kind == 'AggregateParameterType':
            # Kaitai aligns to a byte before every user type, so members
            # are read in line, as `<parameter>_<member>` attributes.
            items = []
            for member in elem.find(NS + 'MemberList'):
                mname = ident(member.get('name'))
                mtype = ref_name(member.get('typeRef'))
                short = shorten([last, mname])[1:] or [mname]
                items.append((f'{fid}_{short[0]}', mtype,
                              self.doc_of(member, mtype), None,
                              parts + (short[0], ), mname))
            return self.sequence(items, phase)

        enc = encoding(elem)
        if kind == 'StringParameterType':
            if phase not in (0, None):
                raise ValueError(f'{fid}: string not on a byte boundary')
            entry['type'] = 'strz'
            entry['encoding'] = enc.get('encoding') or 'UTF-8'
            fixed = enc.find(f'{NS}SizeInBits/{NS}Fixed/{NS}FixedValue')
            if fixed is not None:
                entry['size'] = int(fixed.text) // 8
                size = int(fixed.text)
            else:
                size = None
            return ([self.with_doc(entry,
                                   doc)], {}, [(fid, parts, 'value')], size, 0)

        if kind == 'BinaryParameterType' and local(enc.tag) == \
                'BinaryDataEncoding':
            if phase not in (0, None):
                raise ValueError(f'{fid}: bytes not on a byte boundary')
            fixed = enc.find(f'{NS}SizeInBits/{NS}FixedValue')
            if fixed is not None:
                entry['size'] = int(fixed.text) // 8
                size = int(fixed.text)
            else:
                dyn = enc.find(f'{NS}SizeInBits/{NS}DynamicValue')
                src = ref_name(
                    dyn.find(NS + 'ParameterInstanceRef').get('parameterRef'))
                slope = dyn.find(NS + 'LinearAdjustment')
                if src not in siblings or slope is None or \
                        float(slope.get('slope')) != 8:
                    raise ValueError(f'{fid}: unsupported dynamic size')
                entry['size'] = ident(src)
                size = None
            return ([self.with_doc(entry,
                                   doc)], {}, [(fid, parts, 'bytes')], size, 0)

        bits = int(enc.get('sizeInBits') or elem.get('sizeInBits'))
        aligned = phase == 0 and bits in (8, 16, 32, 64)
        if kind == 'FloatParameterType':
            if aligned and bits in (32, 64):
                entry['type'] = f'f{bits // 8}'
            else:
                # Read the IEEE 754 bits and rebuild the value; the
                # attribute keeps the parameter's name, as when aligned.
                entry['id'] = f'{fid}_bits'
                entry['type'] = f'b{bits}'
                instances[fid] = {'value': float_expr(entry['id'], bits)}
            return ([self.with_doc(entry, doc)], instances, [
                (fid, parts, 'value')
            ], bits, None if phase is None else (phase + bits) % 8)

        signed = elem.get('signed') == 'true' or \
            enc.get('encoding') == 'twosComplement'
        if aligned:
            entry['type'] = f'{"s" if signed else "u"}{bits // 8}'
        elif bits == 1 and kind == 'BooleanParameterType':
            entry['type'] = 'b1'
        else:
            entry['type'] = f'b{bits}'
            if signed:
                entry['id'] = f'{fid}_raw'
                instances[fid] = {
                    'value':
                    f'{fid}_raw >= {1 << (bits - 1)} ? '
                    f'{fid}_raw - {1 << bits} : {fid}_raw'
                }
        if kind == 'EnumeratedParameterType':
            entry['enum'] = self.enum_for(tname, elem, bits)
        return ([self.with_doc(entry, doc)], instances, [
            (fid, parts, 'value')
        ], bits, None if phase is None else (phase + bits) % 8)

    @staticmethod
    def with_doc(entry, doc):
        if doc:
            entry['doc'] = doc
        return entry

    def doc_of(self, elem, tname):
        parts = []
        if elem.get('shortDescription'):
            parts.append(elem.get('shortDescription').strip())
        units = [
            u.text for u in self.x.types[tname].iter(NS + 'Unit') if u.text
        ]
        if units:
            parts.append(f'Unit: {units[0]}.')
        return ' '.join(parts)

    # --- aggregates and containers -------------------------------------

    def sequence(self, items, phase, header_bits=None):
        """
        items: (id, type name, doc, location in container or None).
        Returns (seq, instances, leaves, size in bits or None, end phase).

        A location after the current bit becomes a skipped bit field. A
        location before it (the XTCE overlaps two parameters, as YAMCS
        allows) turns that parameter and the ones after it into instances
        read at their byte position.
        """
        seq, instances, leaves = [], {}, []
        offset = 0
        positional = None
        items = [item + (None, ) * (6 - len(item)) for item in items]
        siblings = {item[1] for item in items}
        siblings |= {item[0] for item in items}
        for fid, tname, doc, location, parts, last in items:
            if location is not None:
                if offset is None:
                    raise ValueError(f'{fid}: location after variable size')
                gap = location - header_bits - offset
                if gap < 0 or positional is not None:
                    positional = location - header_bits
                    offset = positional
                    phase = positional % 8
                elif gap:
                    if phase == 0 and gap % 8 == 0:
                        seq.append({
                            'id': f'skip_before_{fid}',
                            'size': gap // 8
                        })
                    elif gap <= 64:
                        seq.append({
                            'id': f'skip_before_{fid}',
                            'type': f'b{gap}'
                        })
                    else:
                        raise ValueError(f'{fid}: gap of {gap} bits')
                    offset += gap
                    phase = None if phase is None else (phase + gap) % 8
            entries, inst, sub, size, phase = self.field(
                fid, tname, phase, doc, siblings, parts, last)
            if positional is not None:
                if offset is None or offset % 8:
                    raise ValueError(f'{fid}: no byte position')
                for entry in entries:
                    entry = dict(entry)
                    name = entry.pop('id')
                    entry['pos'] = offset // 8
                    instances[name] = entry
            else:
                seq.extend(entries)
            instances.update(inst)
            leaves.extend(sub)
            offset = None if offset is None or size is None else \
                offset + size
        return seq, instances, leaves, offset, phase

    def packet_type(self, apid, cname, cont):
        name = ident(cname) + '_packet'
        items = []
        for entry in cont.find(NS + 'EntryList'):
            pname = ref_name(entry.get('parameterRef'))
            param = self.x.params[pname]
            tname = ref_name(param.get('parameterTypeRef'))
            loc = entry.find(f'{NS}LocationInContainerInBits/{NS}FixedValue')
            ref = entry.find(NS + 'LocationInContainerInBits')
            if ref is not None and ref.get('referenceLocation') != \
                    'containerStart':
                raise ValueError(f'{cname}: unsupported location')
            items.append((ident(pname), tname, self.doc_of(param, tname),
                          int(loc.text) if loc is not None else None))
        self.types[name] = self.sequence(items, 0, PACKET_HEADER_BITS)
        ids = [e['id'] for e in self.types[name][0]] + \
            list(self.types[name][1])
        if len(ids) != len(set(ids)):
            raise ValueError(f'{cname}: attribute names repeat')
        doc = cont.get('shortDescription')
        return name, f'APID {apid}: {cname}' + (f' ({doc})' if doc else '')


HEADER_TYPES = {
    'uslp_primary_header': {
        'doc': 'USLP Transfer Frame Primary Header (CCSDS 732.1-B).',
        'seq': [
            {'id': 'version_number', 'type': 'b4', 'valid': 12},
            {'id': 'spacecraft_id', 'type': 'b16'},
            {'id': 'source_or_destination', 'type': 'b1'},
            {'id': 'vcid', 'type': 'b6'},
            {'id': 'map_id', 'type': 'b4'},
            {'id': 'end_of_frame_primary_header', 'type': 'b1'},
            {'id': 'frame_length', 'type': 'u2',
             'doc': 'Octets in the frame minus one.'},
            {'id': 'bypass_flag', 'type': 'b1'},
            {'id': 'protocol_control_command_flag', 'type': 'b1'},
            {'id': 'spare', 'type': 'b2'},
            {'id': 'ocf_flag', 'type': 'b1'},
            {'id': 'vc_frame_count_length', 'type': 'b3'},
            {'id': 'vc_frame_count', 'size': 'vc_frame_count_length'},
        ],
    },
    'tfdf_header': {
        'doc': 'USLP Transfer Frame Data Field header.',
        'seq': [
            {'id': 'construction_rules', 'type': 'b3'},
            {'id': 'upid', 'type': 'b5'},
            {'id': 'first_header_pointer', 'type': 'u2',
             'if': 'construction_rules < 3'},
        ],
    },
}


def shorten(parts):
    """Drop the leading words a part repeats from the part before it.

    `adcs_cubecomputer_tlm` then `adcs_cubecomputer_port_diagnostics` gives
    `adcs_cubecomputer_tlm` and `port_diagnostics`, and `gnss` then `gnss_info`
    gives `gnss` and `info`; a single shared word of a longer part is kept.
    """
    out = []
    prev = []
    for part in parts:
        words = part.split('_')
        common = 0
        while common < min(len(prev), len(words)) and \
                prev[common] == words[common]:
            common += 1
        if common < min(2, len(prev)):
            common = 0
        if words[common:]:
            out.append('_'.join(words[common:]))
        prev = words
    return out


def field_lines(packets, gen):
    """`:field name: path` lines, one per leaf, names unique."""
    lines = [
        ('uslp_spacecraft_id', 'uslp.spacecraft_id'),
        ('uslp_vcid', 'uslp.vcid'),
        ('uslp_map_id', 'uslp.map_id'),
        ('packet_apid', 'packet.apid'),
        ('packet_sequence_count', 'packet.sequence_count'),
    ]
    names = {name: path for name, path in lines}
    paths = set(names.values())
    for apid, tname in packets:
        leaves = gen.types[tname][2]
        # A packet that holds one aggregate parameter names its values
        # without that parameter's name.
        single = len({parts[0] for _, parts, _ in leaves}) == 1 and \
            all(len(parts) > 1 for _, parts, _ in leaves)
        for attr, parts, kind in leaves:
            if kind == 'bytes':
                continue
            dotted = 'packet.payload.' + attr
            if dotted in paths:
                continue
            if single:
                parts = parts[1:]
            name = '_'.join(parts)
            if name in names and names[name] != dotted:
                # Another packet uses this name for another value: name
                # it after its packet.
                prefix = tname[:-len('_packet')]
                name = '_'.join(shorten([prefix, name]))
            if name in names and names[name] != dotted:
                name = f'{name}_{apid}'
            if name in names:
                continue
            names[name] = dotted
            paths.add(dotted)
            lines.append((name, dotted))
    return lines


class Dumper(yaml.SafeDumper):
    """Indented block sequences, as yamllint expects."""

    def increase_indent(self, flow=False, indentless=False):
        return super().increase_indent(flow, False)


def literal(dumper, data):
    if '\n' in data:
        return dumper.represent_scalar('tag:yaml.org,2002:str',
                                       data,
                                       style='|')
    return dumper.represent_scalar('tag:yaml.org,2002:str', data)


Dumper.add_representer(str, literal)


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[1])
    parser.add_argument('--id', required=True)
    parser.add_argument('--title', required=True)
    parser.add_argument('--source',
                        required=True,
                        help='where the XTCE files come from')
    parser.add_argument('--scid',
                        action='append',
                        default=[],
                        type=lambda v: int(v, 0),
                        help='spacecraft ID to accept (repeat for more)')
    parser.add_argument('xtce', nargs='+')
    args = parser.parse_args()

    xtce = Xtce(args.xtce)
    gen = Generator(xtce)
    packets, cases, docs = [], {}, []
    for apid, cname, cont in xtce.apid_containers():
        tname, doc = gen.packet_type(apid, cname, cont)
        packets.append((apid, tname))
        cases[apid] = tname
        docs.append(doc)

    fields = field_lines(packets, gen)
    doc = (
        f'{args.title}.\n\n'
        'A USLP transfer frame that carries one CCSDS Space Packet; the\n'
        'APID of the packet selects its parameters, which are packed bit\n'
        'after bit. Generated from the XTCE of\n'
        f'{args.source} by contrib/xtce_bits_to_ksy.py;\n'
        'change the XTCE and generate again rather than editing this file.\n\n'
        'Packets:\n' + ''.join(f'  {d}\n' for d in docs) + '\n' +
        ''.join(f':field {n}: {p}\n' for n, p in fields))

    types = copy.deepcopy(HEADER_TYPES)
    if args.scid:
        scid = types['uslp_primary_header']['seq'][1]
        scid['valid'] = {'any-of': args.scid}
        scid['doc'] = 'Accepted: ' + ', '.join(f'0x{v:04X}'
                                               for v in args.scid) + '.'
    types['space_packet'] = {
        'doc': 'CCSDS Space Packet (CCSDS 133.0-B).',
        'seq': [
            {'id': 'version_number', 'type': 'b3'},
            {'id': 'packet_type', 'type': 'b1'},
            {'id': 'secondary_header_flag', 'type': 'b1'},
            {'id': 'apid', 'type': 'b11'},
            {'id': 'sequence_flags', 'type': 'b2'},
            {'id': 'sequence_count', 'type': 'b14'},
            {'id': 'data_length', 'type': 'u2',
             'doc': 'Octets in the packet data field minus one.'},
            {'id': 'secondary_header', 'size': 6,
             'if': 'secondary_header_flag',
             'doc': 'CCSDS unsegmented time code, 4 + 2 octets.'},
            {'id': 'payload',
             'size': 'data_length + 1 - (secondary_header_flag ? 6 : 0)',
             'type': {'switch-on': 'apid', 'cases': cases}},
        ],
    }
    for name, (seq, instances, _, _, _) in gen.types.items():
        types[name] = {'seq': seq}
        if instances:
            types[name]['instances'] = instances

    ksy = {
        'meta': {'id': args.id, 'title': args.title, 'endian': 'be',
                 'bit-endian': 'be'},
        'doc': doc,
        'seq': [
            {'id': 'uslp', 'type': 'uslp_primary_header'},
            {'id': 'tfdf', 'type': 'tfdf_header'},
            {'id': 'packet', 'type': 'space_packet'},
        ],
        'types': types,
        'enums': {
            name: dict(sorted(v.items()))
            for name, v in sorted(gen.enums.items())
        },
    }
    sys.stdout.write('---\n')
    yaml.dump(ksy,
              sys.stdout,
              Dumper=Dumper,
              sort_keys=False,
              width=120,
              allow_unicode=True,
              default_flow_style=False)


if __name__ == '__main__':
    main()
