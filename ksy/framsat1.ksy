---
meta:
  id: framsat1
  title: FRAMSAT-1 (NTNU) housekeeping beacon decoder
  endian: be
  ks-version: '0.10'

doc-ref: https://github.com/OrbitNTNU/framsat1-telemetry-decoder

doc: |
  Decodes the FRAMSAT-1 (Orbit NTNU) housekeeping beacon: a 6-byte transport
  header, 199 bytes of telemetry starting with "FS1.0", and a CRC-32C.
  On air, the satellite replaces FD with FD 7F and DB with FD D7, so every
  field is read through the eb type, which undoes this. The CRC-32C covers
  the 199 telemetry bytes after undoing it.

  :field signature: body.signature
  :field beacon_id: body.beacon_id.v
  :field beacon_type: body.beacon_type.v
  :field uplink_rssi_neg_dbm: body.uplink_rssi.v
  :field telecommands_accepted: body.telecommands_accepted.v
  :field eps_flags: body.eps_flags.v
  :field reboot_count: body.reboot_count.v
  :field battery_mv: body.battery_mv.v
  :field battery_voltage: body.battery_voltage
  :field uptime_s: body.uptime_s.v

seq:
  # The transport header isn't documented by the team. Byte 1 is 0 on every
  # beacon seen so far and nonzero on the short frames.
  - id: transport_header
    size: 6
  - id: body
    type:
      switch-on: transport_header[1]
      cases:
        0: beacon
        _: other_frame

types:
  other_frame:
    doc: short frame of unknown format; its last 4 bytes are a CRC-32C
    seq:
      - id: payload
        size-eos: true

  beacon:
    seq:
      - id: signature
        type: str
        size: 5
        encoding: ASCII
        valid: '"FS1.0"'
      - id: beacon_id
        type: eb
      - id: beacon_type
        type: eb
        doc: 2 = LEOP (just after deployment, sensors off), 1 = normal
      - id: uplink_rssi
        type: eb
        doc: strength of the last uplink heard, in -dBm; 0 = nothing heard
      - id: telecommands_accepted
        type: eu2
      - id: eps_flags
        type: eb
      - id: reboot_count
        type: eu2
      - id: battery_mv
        type: eu2
      - id: uptime_s
        type: eu4
      - id: samples
        type: sample
        repeat: expr
        repeat-expr: 9
      - id: crc32c
        type: eu4
        doc: CRC-32C of the 199 telemetry bytes (after undoing the escapes); not checked here
    instances:
      battery_voltage:
        value: battery_mv.v / 1000.0
      is_leop:
        value: beacon_type.v == 2

  sample:
    doc: one attitude sensor sample, sun sensor (GSS) and earth sensor (ESS)
    seq:
      - id: sample_id
        type: eb
      - id: gss_a
        type: eu2
      - id: gss_b
        type: eu2
      - id: gss_c
        type: eu2
      - id: gss_d
        type: eu2
      - id: ess_x
        type: eb
      - id: ess_y
        type: eb
      - id: ess_illum_1
        type: eb
      - id: ess_illum_2
        type: eb
      - id: ess_illum_3
        type: eb
      - id: sample_size
        type: eu2
      - id: sample_time_s
        type: eu4

  # Before sending, FRAMSAT-1 replaces each DB byte with FD D7 and each FD
  # byte with FD 7F, so FD on air means "the next byte tells you the real one".
  # The CRC only matches after undoing this (checked on 140 frames, 15 stations).
  eb:
    doc: one byte with the FD escape undone
    seq:
      - id: raw
        type: u1
      - id: esc
        type: u1
        if: raw == 0xfd
    instances:
      v:
        value: 'raw != 0xfd ? raw : (esc == 0x7f ? 0xfd : (esc == 0xd7 ? 0xdb : esc))'

  eu2:
    doc: 2-byte big-endian number made of escaped bytes
    seq:
      - id: hi
        type: eb
      - id: lo
        type: eb
    instances:
      v:
        value: (hi.v << 8) | lo.v

  eu4:
    doc: 4-byte big-endian number made of escaped bytes
    seq:
      - id: b0
        type: eb
      - id: b1
        type: eb
      - id: b2
        type: eb
      - id: b3
        type: eb
    instances:
      v:
        value: (b0.v << 24) | (b1.v << 16) | (b2.v << 8) | b3.v
