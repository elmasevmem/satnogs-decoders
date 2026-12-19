#!/usr/bin/env python3
"""
Check the ':field' lines of Kaitai structs without decoding any frame.

satnogsdecoders.decoder.get_fields() exports one value for each
':field <name>: <path>' line in the top-level doc of a struct.
It silently leaves out a field whose path does not exist, and
SatNOGS DB cannot store a value that is a list, a structure or
raw bytes in InfluxDB.

This script follows each path through the 'seq', 'instances' and
'params' of the struct's types and reports the fields whose path:

- does not exist,
- ends at a list (an attribute with 'repeat'),
- ends at a structure (an attribute with a user-defined type),
- ends at raw bytes (an attribute without 'type').

A 'switch-on' type is followed into each of its cases.
A path has to exist in only one case, but it is reported if it
ends at a list, a structure or raw bytes in any case.
A path that goes on past a 'value' instance is not checked,
because the type of a value is only known after decoding.

The exit status is 1 if a problem is found, otherwise 0.
"""

import argparse
import collections
import re
import sys

import yaml

# Same as FIELD_REGEX and UNKNOWN_SIZE_NOTATION in satnogsdecoders.decoder
FIELD_REGEX = re.compile(
    r':field (?P<field>[\*\w]+): (?P<attribute>.*?)'
    r'(?:(?=:field)|\Z|\n)', re.S)
UNKNOWN_SIZE_NOTATION = '___'

FIELD_LINE_REGEX = re.compile(r':field (?P<field>[\*\w]+):')
BUILTIN_TYPE_REGEX = re.compile(
    r'^(?:[us][1248]|f[48]|b[0-9]+)(?:le|be)?$|^(?:str|strz|bool)$')
# Param types whose values can be anything
UNCHECKED_TYPES = ('any', 'struct', 'io')

# How following a path can end
EXISTS = 'exists'
MISSING = 'missing'
BAD_END = 'bad end'
UNCHECKED = 'unchecked'

# 'depth' is the number of path steps followed before the path ended
Result = collections.namedtuple('Result', ['outcome', 'depth', 'message'])

# The C loader is much faster, but PyYAML can be built without it
SafeLoader = getattr(yaml, 'CSafeLoader', yaml.SafeLoader)


def get_attributes(type_spec):
    """
    Return the 'seq' attributes, instances and params of a type by name
    """
    attributes = {}
    for attribute in type_spec.get('seq') or []:
        if 'id' in attribute:
            attributes[attribute['id']] = attribute
    attributes.update(type_spec.get('instances') or {})
    for param in type_spec.get('params') or []:
        # A param without a type can hold any value
        attributes[param['id']] = dict({'type': 'any'}, **param)
    return attributes


def find_type(type_name, scopes):
    """
    Look up a user-defined type the way the Kaitai compiler does:
    in the 'types' of the innermost scope first, then further out.

    Return the type and its own scopes, or (None, None) if not found.
    """
    parts = type_name.split('::')
    for i, scope in enumerate(scopes):
        type_spec = (scope.get('types') or {}).get(parts[0])
        if type_spec is None:
            continue
        type_scopes = [type_spec] + scopes[i:]
        for part in parts[1:]:
            type_spec = (type_spec.get('types') or {}).get(part)
            if type_spec is None:
                return None, None
            type_scopes = [type_spec] + type_scopes
        return type_spec, type_scopes
    return None, None


def follow_type(steps, type_name, type_spec, scopes, depth):
    """
    Follow the path steps inside a type

    Return a list of Results, one for each way the path can go:
    a 'switch-on' type can lead to more than one.
    """
    name, steps = steps[0], steps[1:]
    attribute = get_attributes(type_spec).get(name)
    if attribute is None:
        message = f"no attribute '{name}' in type '{type_name}'"
        if '[' in name:
            message += " (write '.0' instead of '[0]')"
        return [Result(MISSING, depth, message)]
    return follow_attribute(steps, name, attribute, scopes, depth + 1)


def follow_attribute(steps, name, attribute, scopes, depth):
    """
    Follow the path steps from an attribute
    """
    attribute_type = attribute.get('type')
    is_list = 'repeat' in attribute
    if isinstance(attribute_type, str) and attribute_type.endswith('[]'):
        # A param that holds a list
        is_list = True
        attribute_type = attribute_type[:-2]

    if is_list:
        if not steps:
            return [
                Result(
                    BAD_END, depth, f"ends at a list ('{name}' is repeated),"
                    f" export single items like '{name}.0' instead")
            ]
        index, steps = steps[0], steps[1:]
        if not (index.isdigit() or index == UNKNOWN_SIZE_NOTATION):
            return [
                Result(MISSING, depth,
                       f"'{name}' is a list, but '{index}' is not an index")
            ]
        depth += 1

    if 'value' in attribute:
        return [Result(UNCHECKED if steps else EXISTS, depth, '')]
    if 'enum' in attribute:
        return follow_single_value(steps, name, depth)
    if attribute_type is None:
        return follow_single_value(
            steps, name, depth, f"ends at raw bytes ('{name}' has no type)")

    if isinstance(attribute_type, dict):
        # 'switch-on': follow every case
        types = (attribute_type.get('cases') or {}).values()
    else:
        types = [attribute_type]
    results = []
    for type_name in types:
        results += follow_type_name(steps, name, str(type_name), scopes, depth)
    return results


def follow_type_name(steps, name, type_name, scopes, depth):
    """
    Follow the path steps into the type of attribute 'name'
    """
    type_name = type_name.split('(')[0].strip()  # drop type arguments
    if BUILTIN_TYPE_REGEX.match(type_name):
        return follow_single_value(steps, name, depth)
    if type_name == 'bytes':
        return follow_single_value(steps, name, depth,
                                   f"ends at raw bytes ('{name}')")
    if type_name in UNCHECKED_TYPES:
        return [Result(UNCHECKED, depth, '')]

    type_spec, type_scopes = find_type(type_name, scopes)
    if type_spec is None:
        # For example a type imported from another file
        return [Result(UNCHECKED, depth, '')]
    if not steps:
        return [
            Result(
                BAD_END, depth, f"ends at a structure ('{name}' is a "
                f"'{type_name}'), not at a single value")
        ]
    return follow_type(steps, type_name, type_spec, type_scopes, depth)


def follow_single_value(steps, name, depth, problem=None):
    """
    End the path at attribute 'name', which holds a single value

    'problem' says why the value cannot be stored, if it cannot.
    """
    if steps:
        return [
            Result(MISSING, depth, f"'{name}' has no attribute '{steps[0]}'")
        ]
    if problem:
        return [Result(BAD_END, depth, problem)]
    return [Result(EXISTS, depth, '')]


def check_field(ksy, path):
    """
    Check the path of one field

    Return a description of the problem, or None if there is none.
    """
    steps = path.strip().split('.')
    if '' in steps:
        return 'path has an empty part'
    results = follow_type(steps, ksy['meta']['id'], ksy, [ksy], 0)

    for result in results:
        if result.outcome == BAD_END:
            return result.message
    if results and all(result.outcome == MISSING for result in results):
        # Describe the case that got furthest along the path
        furthest = max(results, key=lambda result: result.depth)
        return f'path does not exist: {furthest.message}'
    return None


def check_file(filename):
    """
    Check all fields of a Kaitai struct

    Return the number of fields and a list of (line, field, problem).
    """
    with open(filename, 'r', encoding='utf-8') as ksy_file:
        text = ksy_file.read()
    ksy = yaml.load(text, Loader=SafeLoader)

    field_lines = {}
    for line_number, line in enumerate(text.splitlines(), start=1):
        match = FIELD_LINE_REGEX.search(line)
        if match:
            field_lines.setdefault(match.group('field'), line_number)

    problems = []
    fields = FIELD_REGEX.findall(ksy.get('doc') or '')
    for field, path in fields:
        problem = check_field(ksy, path)
        if problem:
            problems.append((field_lines.get(field, 0), field, problem))
    return len(fields), problems


def main():
    """
    Check the Kaitai structs given on the command line
    """
    parser = argparse.ArgumentParser(
        description="Check that the paths of the ':field' lines of Kaitai "
        'structs exist and end at a single value (a number, a string or '
        'an enum), without decoding any frame.')
    parser.add_argument('ksy_files',
                        nargs='+',
                        metavar='ksy_file',
                        help='Kaitai Struct file')
    args = parser.parse_args()

    total_fields = 0
    total_problems = 0
    for filename in args.ksy_files:
        num_fields, problems = check_file(filename)
        total_fields += num_fields
        total_problems += len(problems)
        for line, field, problem in problems:
            print(f'{filename}:{line}: {field}: {problem}')

    print(
        f'{total_problems} problem(s) in {total_fields} field(s) of '
        f'{len(args.ksy_files)} file(s)',
        file=sys.stderr)
    return 1 if total_problems else 0


if __name__ == '__main__':
    sys.exit(main())
