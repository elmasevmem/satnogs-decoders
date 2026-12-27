"""
Pytest module to test the hadesr decoder with frames received from HADES-R
"""
import pytest

from satnogsdecoders import decoder

SUNSENSORS = ('6D004000400020002000200020003B00380038003A00370039'
              'FFD3FFD3FFD3FFD3FFD3FFD3000000000000000000000000'
              '002B002A002A002A0021002A002D00060101001400ED000D'
              '0BEB012800460050009A0067018404B30141004A008400F6'
              '000000000000000000000000003BFFD40000002B03B20EE8'
              '0E5C000000004C000000004C')
TIMESERIES = ('ED966B020003505255585B616466696D6F74777A7B7A7B78'
              '746F6C67635F5A5653504E4E')
SMARTIR = ('FD2F1600000215000000000000000000000000000000000000'
           'F00AE60ADE0AF20A6F007309B702')


def decode(frame):
    """Decode a hex frame and check that it is consumed completely"""
    struct = getattr(decoder, 'Hadesr').from_bytes(bytes.fromhex(frame))
    assert struct._io.is_eof()  # pylint: disable=protected-access
    return decoder.get_fields(struct, empty=False)


def test_sunsensors():
    """Type 6: light sensor samples"""
    fields = decode(SUNSENSORS)
    assert [fields[f'sun_td{i}'] for i in range(6)] == [64, 64] + [32] * 4
    assert fields['sun_v0_0'] == 59
    assert fields['sun_v1_5'] == -45
    assert fields['sun_v7_5'] == 0
    assert [fields[f'sun_peak{i}'] for i in range(8)] \
        == [59, -44, 0, 43, 946, 3816, 3676, 0]
    assert [fields[f'sun_err{i}'] for i in range(8)] \
        == [0, 0, 76, 0, 0, 0, 0, 76]


def test_timeseries():
    """Type 14: time series of one variable"""
    fields = decode(TIMESERIES)
    assert fields['sclock'] == 158614
    assert fields['ts_variable'] == 3
    assert fields['ts_byte0'] == 80
    assert fields['ts_byte29'] == 78


def test_smartir():
    """Type 15: SMART-IR experiment data"""
    fields = decode(SMARTIR)
    assert fields['experiment_clock'] == 5679
    assert fields['experiment_id'] == 2
    assert fields['frame_number'] == 21
    assert fields['ir_data0'] == 0
    assert fields['ir_data18'] == 0xF0
    assert [fields[f'ir_word{i}'] for i in range(7)] \
        == [2800, 2790, 2782, 2802, 111, 2419, 695]


@pytest.mark.parametrize('payload', ['00' * 6, '00' * 41])
def test_experiment_other_satellites(payload):
    """Type 15 from other satellites is not parsed as SMART-IR"""
    fields = decode('FC' + payload)
    assert fields['type'] == 15
    assert 'ir_data0' not in fields
