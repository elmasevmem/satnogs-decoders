"""
`pytest` testing framework file for contrib/check_fields.py
"""

import pathlib
import subprocess
import sys
import textwrap

CHECK_FIELDS = (pathlib.Path(__file__).resolve().parent.parent / 'contrib' /
                'check_fields.py')
KSY_DIR = pathlib.Path(__file__).resolve().parent.parent / 'ksy'

# The ':field' lines of each test go in place of {fields}
STRUCT = textwrap.dedent("""\
    meta:
      id: test_sat
      endian: be
    doc: |
    {fields}
    seq:
      - id: header
        type: header
      - id: temps
        type: temp
        repeat: expr
        repeat-expr: 2
      - id: payload
        type: payload(header.number)
    types:
      header:
        seq:
          - id: number
            type: u2
          - id: mode
            type: u1
            enum: modes
          - id: callsign
            type: str
            size: 6
            encoding: ASCII
          - id: battery_raw
            type: u2
          - id: spare
            size: 2
        instances:
          battery_v:
            value: battery_raw * 0.01
      temp:
        seq:
          - id: celsius
            type: s1
      payload:
        params:
          - id: length
            type: u2
        seq:
          - id: kind
            type: u1
          - id: body
            type:
              switch-on: kind
              cases:
                1: eps
                2: obc
        types:
          eps:
            seq:
              - id: voltage
                type: u2
          obc:
            seq:
              - id: counter
                type: u4
    enums:
      modes:
        0: safe
        1: nominal
    """)


def check_fields(tmp_path, *fields):
    """
    Run check_fields.py on STRUCT with the given ':field' lines

    Return the exit status and the output without the file name.
    """
    ksy = tmp_path / 'test_sat.ksy'
    ksy.write_text(
        STRUCT.format(fields='\n'.join('  ' + field for field in fields)))
    result = subprocess.run(
        [sys.executable, str(CHECK_FIELDS),
         str(ksy)],
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        universal_newlines=True,
        check=False)
    return result.returncode, result.stdout.replace(f'{ksy}:', '')


def test_valid_fields(tmp_path):
    """
    Numbers, enums, strings, value instances, list items, params and
    fields that exist in one 'switch-on' case only are fine
    """
    assert check_fields(
        tmp_path,
        ':field number: header.number',
        ':field mode: header.mode',
        ':field callsign: header.callsign',
        ':field battery_v: header.battery_v',
        ':field temp_0: temps.0.celsius',
        ':field temps___celsius: temps.___.celsius',
        ':field length: payload.length',
        ':field voltage: payload.body.voltage',
        ':field counter: payload.body.counter',
    ) == (0, '')


def test_missing_attribute(tmp_path):
    """
    A path that does not exist is reported with its line number
    """
    assert check_fields(
        tmp_path,
        ':field number: header.number',
        ':field mode: header.mod',
    ) == (1, '6: mode: path does not exist: '
          "no attribute 'mod' in type 'header'\n")


def test_missing_in_every_case(tmp_path):
    """
    A path that exists in no 'switch-on' case is reported
    """
    assert check_fields(
        tmp_path,
        ':field current: payload.body.current',
    ) == (1, '5: current: path does not exist: '
          "no attribute 'current' in type 'eps'\n")


def test_bracket_index(tmp_path):
    """
    get_fields() indexes lists with '.0', not '[0]'
    """
    assert check_fields(
        tmp_path,
        ':field temp_0: temps[0].celsius',
    ) == (1, '5: temp_0: path does not exist: '
          "no attribute 'temps[0]' in type 'test_sat' "
          "(write '.0' instead of '[0]')\n")


def test_list_without_index(tmp_path):
    """
    An attribute of a list item needs the index of the item
    """
    assert check_fields(
        tmp_path,
        ':field celsius: temps.celsius',
    ) == (1, '5: celsius: path does not exist: '
          "'temps' is a list, but 'celsius' is not an index\n")


def test_attribute_of_number(tmp_path):
    """
    A number has no attributes
    """
    assert check_fields(
        tmp_path,
        ':field number: header.number.value',
    ) == (1, '5: number: path does not exist: '
          "'number' has no attribute 'value'\n")


def test_ends_at_list(tmp_path):
    """
    A list cannot be stored
    """
    assert check_fields(
        tmp_path,
        ':field temps: temps',
    ) == (1, "5: temps: ends at a list ('temps' is repeated), "
          "export single items like 'temps.0' instead\n")


def test_ends_at_structure(tmp_path):
    """
    A structure cannot be stored, also when it is a 'switch-on' case
    """
    assert check_fields(
        tmp_path,
        ':field header: header',
        ':field body: payload.body',
    ) == (1, "5: header: ends at a structure ('header' is a 'header'), "
          'not at a single value\n'
          "6: body: ends at a structure ('body' is a 'eps'), "
          'not at a single value\n')


def test_ends_at_raw_bytes(tmp_path):
    """
    Raw bytes cannot be stored
    """
    assert check_fields(
        tmp_path,
        ':field spare: header.spare',
    ) == (1, "5: spare: ends at raw bytes ('spare' has no type)\n")


def test_empty_part(tmp_path):
    """
    A path with an empty part does not exist
    """
    assert check_fields(
        tmp_path,
        ':field number: header..number',
    ) == (1, '5: number: path has an empty part\n')


def test_path_past_value_instance(tmp_path):
    """
    The type of a value instance is not known before decoding,
    so a path that goes on past one is not checked
    """
    assert check_fields(
        tmp_path,
        ':field battery_v: header.battery_v.something',
    ) == (0, '')


def test_all_decoders():
    """
    The script can follow the paths of every decoder in this repository
    """
    result = subprocess.run([sys.executable, str(CHECK_FIELDS)] +
                            sorted(str(ksy) for ksy in KSY_DIR.glob('*.ksy')),
                            stdout=subprocess.PIPE,
                            stderr=subprocess.PIPE,
                            universal_newlines=True,
                            check=False)
    assert result.returncode in (0, 1)
    assert result.stderr.endswith(' file(s)\n')
