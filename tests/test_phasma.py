"""
`pytest` testing framework file for PHASMA decoders
"""

import kaitaistruct
import pytest

from satnogsdecoders import decoder
from tests.shared_methods import check_type, load_objects

LAMARR_EXCEPTION_104 = (
    'mixer lock exception | File: WEST_TOPDIR/phasma-obc-software/sat'
    'nogs-comms-software-mcu/libsatnogs-comms/src/rf_frontend24.cpp:5')
DIRAC_EXCEPTION_104 = (
    'Timeout occurred | File: WEST_TOPDIR/phasma-obc-software/satnogs'
    '-comms-software-mcu/libsatnogs-comms/src/radio.cpp:828 | Severit')

# In-orbit frames of PHASMA-LAMARR (NORAD 66673) from SatNOGS DB, one per
# packet type: frame, octets up to the end of the packet (the rest is
# not read), number of fields, some of the values.
LAMARR_PACKETS = [
    [
        # APID 103, 2026-12-08 09:19:16 UTC
        bytes.fromhex(
            'c446b000003200e00067c0c70023a940f6c00d3eb21643000000003e096b7f'
            '3ef07c1f402b7b424036ab8d4054dd2fb020665b00000000'),
        50,
        25,
        {
            'packet_apid': 103,
            'power_vin': 7.7109437,
            'power_iin': 0.347826093,
            'power_vbat': 3.32599998,
            'power_sband_en': True,
        }
    ],
    [
        # APID 104, 2026-12-08 09:24:03 UTC
        bytes.fromhex(
            'c446b00000ce00e00068c0eb00bf00000000051295870001018941a4000041'
            'a9800041a200000001d5a07830069f8678cf000000001f030c311fa1f07c20'
            '421a812045385f202a872b59c06d69786572206c6f636b2065786365707469'
            '6f6e207c2046696c653a20574553545f544f504449522f706861736d612d6f'
            '62632d736f6674776172652f7361746e6f67732d636f6d6d732d736f667477'
            '6172652d6d63752f6c69627361746e6f67732d636f6d6d732f7372632f7266'
            '5f66726f6e74656e6432342e6370703a35002fd75f55583f46'),
        206,
        53,
        {
            'packet_apid': 104,
            'boot_cnt': 65929,
            'sens_temp_pcb': 20.5,
            'power_vin': 7.51172495,
            'rst_reason_reset_software': True,
            'exception': LAMARR_EXCEPTION_104,
        }
    ],
    [
        # APID 108, 2026-12-08 09:19:53 UTC
        bytes.fromhex(
            'c446b000006700e0006cc0dd005800000000050ec91800000001a254f327a0'
            '00000023000001f40101000000080000001900000bb8000000080000000c00'
            '00001ac281dddac304f27e43aa733445efb9af48f9fd590000000004dc93d6'
            '0000000004dc93d6651db000000000'),
        103,
        25,
        {
            'packet_apid': 108,
            'current_time_epoch_ms_time_src': 'gnss_assisted_rtc',
            'gnss_info_satellites_cnt': 35,
            'gnss_nav_latitude': -64.9333038,
            'gnss_nav_altitude': 511978.781,
        }
    ],
    [
        # APID 207, 2026-12-08 09:19:34 UTC
        bytes.fromhex(
            'c446b000004b00e000cfc026003c0000001e0000001e0000001e0000001800'
            '00003d0000002da06e6666a0719999a0766666a0799999a07ccccd20800000'
            '000000088200028002010000aa0f00000000'),
        75,
        50,
        {
            'packet_apid': 207,
            'uhf_tlm_period_secs': 61,
            'power_critical_entry_voltage_v': 6.9000001,
            'power_nominal_adcs_policy': 'on',
            'adcs_manual_ctrl_mode': 'y_spin',
        }
    ],
    [
        # APID 118, 2026-12-08 09:17:20 UTC
        bytes.fromhex(
            'c446b000006a00e00076c0c1005b0303018003000000030000008000000000'
            '00000000006de570cf8bc4283b4f9f71528a13fd77e08e125e66e82b14e336'
            '4de78df9fdfe706861736d612d6f62632e7369676e65642e736c6f74312d76'
            '312e302e32322e62696e0000151f00000000'),
        106,
        23,
        {
            'packet_apid': 118,
            'ota_session_info_session': 3,
            'ota_session_info_destination': 'mcu_littlefs',
            'ota_session_info_total_size': 786432,
            'ota_session_name': 'phasma-obc.signed.slot1-v1.0.22.bin',
        }
    ],
    [
        # APID 210, 2026-12-08 09:23:15 UTC
        bytes.fromhex(
            'c446b00000a500e000d2c0350096020140f6e96c40558cb93e12a7a440a197'
            'ad3c5f795b4140bec03b87705640fef7d13b001f75415421183d042071417a'
            'd6c83c50331e41639cf83c98255b40fce74c3ba02752401e40dc3ee8390441'
            '7318d83d382d3840f6e96c3eafb0b33c402f303bae10493c0d434a3b828c37'
            '3f26a5613b2e1049405546173ddf04de40f656143db2e2753c402f303b2e10'
            '493c402f303b2e1049705a7361746e'),
        165,
        44,
        {
            'packet_apid': 210,
            'power_tlm_status': 'nominal',
            'charging': 'discharging',
            'vbat': 7.71599388,
            'i_obc': 0.343144983,
        }
    ],
    [
        # APID 217, 2026-12-08 09:23:15 UTC
        bytes.fromhex(
            'c446b000011b00e000d9c035010c000102020000010202ffff390ce2d80beb'
            'c2000000000000000000000000003f800000bd8f5c29bc23d70a3bf5c28f39'
            '0ce2d823c34600000000000000000000000000000000000000000000000000'
            '0000000000000000000000000000000000000000000000003ff00000000000'
            '00000000000000000000000000000000000000000000000000bf847ae147ae'
            '147bbfc0a3d70a3d70a4bfc1eb851eb851ecbf847ae147ae147bbfc9999999'
            '99999abfc1eb851eb851ecb4985b4d3288dae1b24c4f443f46f0068db8bac7'
            '3f1a36e2eb1c432dbf1a36e2eb1c432d3fd6c8b4395810623fe83126e978d4'
            'fe3fe6d0e56041893700000000000000000000000000000000000000000000'
            '00000280ffef8f3c10'),
        283,
        54,
        {
            'packet_apid': 217,
            'op_mode': 'manual',
            'actual_est_mode_main': 'gyro',
            'est_highres_quat_q3': 1.0,
            'est_backup_rate_orc_y': -0.13,
            'est_backup_gyr_torque_x': -2.83786363e-07,
        }
    ],
    [
        # APID 200, 2026-12-08 09:23:04 UTC
        bytes.fromhex(
            'c446b000013300e000c8c03501243e4330cc40f60d833c9840f33c59815c3b'
            '8770564140877f3f69f30b40f3a0833c5f795b40a197ad3e19a36f40558cb9'
            '40f3bf0b3f2ae6103c402f303b2e10493c402f303b2e10493c402f303bae10'
            '493c0d434a3b828c373f26a5613b2e1049405546173de9e5e241a29fc0417a'
            'd6c83c50331e3ba0275243649bfc4367174041739cf93d3c2e343b001f7543'
            '659a1843669832401e40dc3ee0370d3b001f7543659a1843671740416318d7'
            '3ca027523b001f75426d7be8426f782040fdef8f3ba027523ba02752426f78'
            '2042717458415108513d08216c3a801f75426d7be84271745840fce74c3b00'
            '1f753a801f75426f78204271745840fdef8f3a801f753c302b41426f782042'
            '71745840fdef8f3c1023643b001f75426f7820427370904177c820f14a0000'
            '0000'),
        307,
        78,
        {
            'packet_apid': 200,
            'vpcmbatv': 7.61334372,
            'vpcm12v': 12.0330801,
            'ipcm3v3': 0.150037512,
            'tbrd': 20.3280029,
            'vbcr1': 15.6774368,
        }
    ],
]

# In-orbit frames of PHASMA-DIRAC (NORAD 66681) from SatNOGS DB, one per
# packet type: frame, octets up to the end of the packet (the rest is
# not read), number of fields, some of the values.
DIRAC_PACKETS = [
    [
        # APID 204, 2026-12-07 20:52:29 UTC
        bytes.fromhex(
            'c4469000003c00e000ccc000002d41000f713f126499a0aa03901e01406820'
            '509bcb1e014068202b304f20b26dc0105c6528082efe260417194a00a60a00'
            '000000'),
        60,
        21,
        {
            'packet_apid': 204,
            'bat_vbat': 8.00376987,
            'bat_idirbat': 'discharging',
            'bat_tbat1': 14.3035889,
        }
    ],
    [
        # APID 207, 2026-12-07 20:52:29 UTC
        bytes.fromhex(
            'c4469000002800e000cfc00000190000001e0000001e0000001e0000001800'
            '00001e000000238037bc8820b26d'),
        40,
        12,
        {
            'packet_apid': 207,
            'uhf_tlm_period_secs': 30,
            'sband_tlm_period_secs': 35,
            'satellite_commissioned': True,
        }
    ],
    [
        # APID 104, 2026-12-07 20:53:03 UTC
        bytes.fromhex(
            'c446900000ce00e00068c09600bf00000002bee2bdbc000000a2414d000041'
            '320000412c00000006d4208050039edc0b819da4e2ff1f2740509eeaaaaa9f'
            '9c64d39fd1a7b9a02a3d70d9c054696d656f7574206f63637572726564207c'
            '2046696c653a20574553545f544f504449522f706861736d612d6f62632d73'
            '6f6674776172652f7361746e6f67732d636f6d6d732d736f6674776172652d'
            '6d63752f6c69627361746e6f67732d636f6d6d732f7372632f726164696f2e'
            '6370703a383238207c20536576657269740000ec2d00000000'),
        206,
        53,
        {
            'packet_apid': 104,
            'uptime_ms': 11792465340,
            'boot_cnt': 162,
            'power_vin': 8.03906918,
            'sens_temp_pcb': 12.8125,
            'exception': DIRAC_EXCEPTION_104,
        }
    ],
    [
        # APID 107, 2026-12-07 20:53:03 UTC
        bytes.fromhex(
            'c4469000008200e0006bc0960073b00000000000000000011b629000000000'
            '00000000000000000000a9880000000000000015528e41f615b00000000000'
            '0000000003fe00000480000000000000000003cbaca0000000200000000000'
            '0012c0000021800000000000000001521363d85540000000000001521363d8'
            '554000006116c32f736174'),
        130,
        39,
        {
            'packet_apid': 107,
            'uhf_stats_tx_frames': 2321490,
            'uhf_stats_last_rssi': -91.0,
            'sband_stats_rx_frames': 150,
            'sband_state': 'tx',
        }
    ],
]

DECODERS = [
    ('Phasmalamarr', LAMARR_PACKETS),
    ('Phasmadirac', DIRAC_PACKETS),
]


@pytest.mark.parametrize('dut, packets', DECODERS)
def test_answer(dut, packets):
    """
    `pytest` entry point
    """

    for frame, _, count, expected in packets:
        result = load_objects(decoder, dut, frame)
        assert check_type(result) == count
        for key, value in expected.items():
            if isinstance(value, float):
                assert result[key] == pytest.approx(value)
            else:
                assert result[key] == value


@pytest.mark.parametrize('dut, packets', DECODERS)
def test_reject_incomplete_or_foreign(dut, packets):
    """
    Truncated frames and frames of the other satellite must not decode
    """

    errors = (EOFError, kaitaistruct.ValidationFailedError)
    for frame, end, _, _ in packets:
        for cut in range(0, end, 5):
            with pytest.raises(errors):
                load_objects(decoder, dut, frame[:cut])
        # spacecraft ID 0x446B (LAMARR) <-> 0x4469 (DIRAC)
        foreign = bytearray(frame)
        foreign[2] ^= 0x20
        with pytest.raises(errors):
            load_objects(decoder, dut, bytes(foreign))


if __name__ == '__main__':
    pytest.main()
