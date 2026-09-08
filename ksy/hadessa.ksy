meta:
  id: hadessa
  title: HADES-SA (SpinnyONE) - Temperature packet
  endian: le
doc-ref: https://github.com/AMSAT-EA/HADES-SA_SpinnyONE
doc: |
  Decoder for the HADES-SA (SpinnyONE) satellite "temperature" telemetry
  packet (packet type 2). Verified against real frames received through
  the SatNOGS network for satellite NORAD ID 68446.

  Frame structure and field meaning were taken from the satellite team's
  own reference decoder (AMSAT-EA/HADES-SA_SpinnyONE on GitHub). The
  packet length used here (15 bytes) was confirmed against real captured
  data — the reference source code's own size table listed 17 bytes
  (including a trailing checksum field), but no checksum is actually
  present in the frames received on the ground.

  Byte order (little-endian) for the `sclock` field was determined
  empirically: decoding it as little-endian produced values that increase
  monotonically and consistently with the real elapsed time between two
  observations; big-endian did not.
seq:
  - id: packettype_address
    type: u1
    doc: High nibble = packet type (2 = temperature), low nibble = satellite id (3 = HADES-SA)
  - id: sclock
    type: u4
    doc: Onboard clock, in seconds. Confirmed little-endian against real data.
  - id: tpa_raw
    type: u1
    doc: Raw byte for solar panel A temperature. 255 = no data.
  - id: tpb_raw
    type: u1
    doc: Raw byte for solar panel B temperature. 255 = no data.
  - id: tpc_raw
    type: u1
    doc: Raw byte for solar panel C temperature. 255 = no data.
  - id: tpd_raw
    type: u1
    doc: Raw byte for solar panel D temperature. 255 = no data.
  - id: tpe_raw
    type: u1
    doc: Raw byte for solar panel E temperature. 255 = no data.
  - id: teps_raw
    type: u1
    doc: Raw byte for EPS (power system) temperature. 255 = no data.
  - id: ttx_raw
    type: u1
    doc: Raw byte for transmitter temperature. 255 = no data.
  - id: ttx2_raw
    type: u1
    doc: Raw byte for transmitter temperature (2nd sensor). 255 = no data.
  - id: trx_raw
    type: u1
    doc: Raw byte for receiver temperature. 255 = no data.
  - id: tcpu_raw
    type: u1
    doc: Raw byte for CPU temperature. 255 = no data.
instances:
  packet_type:
    value: packettype_address >> 4
    doc: Should always be 2 for this packet.
  satellite_id:
    value: packettype_address & 0x0f
    doc: Should always be 3 for HADES-SA.
  tpa_celsius:
    value: 'tpa_raw == 0xff ? -1000.0 : (tpa_raw / 2.0) - 40.0'
    doc: -1000.0 is used as a sentinel meaning "no data" (raw byte was 255).
  tpb_celsius:
    value: 'tpb_raw == 0xff ? -1000.0 : (tpb_raw / 2.0) - 40.0'
  tpc_celsius:
    value: 'tpc_raw == 0xff ? -1000.0 : (tpc_raw / 2.0) - 40.0'
  tpd_celsius:
    value: 'tpd_raw == 0xff ? -1000.0 : (tpd_raw / 2.0) - 40.0'
  tpe_celsius:
    value: 'tpe_raw == 0xff ? -1000.0 : (tpe_raw / 2.0) - 40.0'
  teps_celsius:
    value: 'teps_raw == 0xff ? -1000.0 : (teps_raw / 2.0) - 40.0'
  ttx_celsius:
    value: 'ttx_raw == 0xff ? -1000.0 : (ttx_raw / 2.0) - 40.0'
  ttx2_celsius:
    value: 'ttx2_raw == 0xff ? -1000.0 : (ttx2_raw / 2.0) - 40.0'
  trx_celsius:
    value: 'trx_raw == 0xff ? -1000.0 : (trx_raw / 2.0) - 40.0'
  tcpu_celsius:
    value: 'tcpu_raw == 0xff ? -1000.0 : (tcpu_raw / 2.0) - 40.0'
