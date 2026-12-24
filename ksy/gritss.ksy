meta:
  id: gritss
  title: GRITSS (NORAD 69931) AX.25 telemetry downlink
  license: CC0-1.0
  endian: le
  encoding: ASCII
doc: |
  GRITSS (ISISpace / UMass Lowell / NASA geodetic-technology 3U CubeSat,
  launched 2026-07-07) transmits AX.25 UI frames (1k2 BPSK, G3RUH,
  401.250 MHz). The SatNOGS demodulator output carries header + info
  field; the AX.25 FCS is validated and stripped by the demodulator
  (no X.25 residue validates on any corpus file).

  The info field opens with a type byte that determines the frame
  length 1:1 (corpus of 1,514 files, 2026-07-07..2026-11-20):
  0x00->24 B (short), 0x8C->164, 0x8D->161, 0x8E->151, 0x8F->156,
  0x93->121, 0xA0->187, 0xA2->156, 0xA4->36 (one fixed frame),
  0xB4->169, 0xB6->180. All long types share an 18-byte info header:
  type, 0x00, Unix timestamp (u32le, the sampling time), a 24-bit
  sequence counter shared across types, and a 9-byte status block
  (00 80 <6 analog bytes> 0f).

  Per-type bodies: 0x8F carries 9 EPS (voltage mV, current mA) uint16
  pairs at info offset 66; 0xA2 carries mission-elapsed seconds and an
  ECI state vector (position m, velocity m/s, float32le) plus angular
  rates and a unit vector; 0x8C carries six int16 temperature-class
  channels at info offset 90; 0x8D carries eight int32 channels at
  info offset 22; 0xA0 carries an 8-byte ASCII status slot at info
  offset 124 ('NOV:358 ', 'PROC:416', ...); 0xB6 carries three
  18-byte timestamped records. 0x93 is a sparse frame, zero-filled
  except head and tail. 0xB4's record stream and the interiors of
  several types remain opaque (see the lane record).

  Grammar validated against the full public SatNOGS archive corpus:
  1,509 of 1,514 files parse (the 5 failures are demod artefacts -
  four non-frame noise files and one header-corrupted frame,
  enumerated in the record); truncated demod variants of known
  types parse via the size-eos opaque tails.
seq:
  - id: dst_addr
    contents: [0x8e, 0xa4, 0xa8, 0xa6, 0x8c, 0x9a, 0xe2]
    doc: AX.25 destination address 'GRTSFM' SSID 1 (shifted encoding).
  - id: src_addr
    contents: [0x8e, 0xa4, 0xa8, 0xa6, 0x8c, 0x9a, 0x61]
    doc: AX.25 source address 'GRTSFM' SSID 0, last-address bit set.
  - id: control
    contents: [0x03]
    doc: AX.25 UI frame control byte.
  - id: pid
    contents: [0xf0]
    doc: AX.25 PID, no layer-3 protocol.
  - id: info
    type:
      switch-on: info_type_peek
      cases:
        0x00: info_short
        0xa4: info_fixed
        _: info_long
instances:
  info_type_peek:
    pos: 16
    type: u1
types:
  info_short:
    doc: Type 0x00, 8-byte info - short beacon/ack form.
    seq:
      - id: body
        size-eos: true
  info_fixed:
    doc: |
      Type 0xA4, 20-byte info. The corpus holds exactly one distinct
      frame of this type (repeated verbatim in a single observation):
      a4 fa aa 09 04 03 followed by zeros.
    seq:
      - id: body
        size-eos: true
  info_long:
    seq:
      - id: msg_type
        type: u1
        doc: The type byte (also peeked by the root switch).
      - id: reserved
        type: u1
        doc: Always 0x00 in the corpus (long types).
      - id: timestamp
        type: u4le
        doc: |
          Unix time (s) the data was sampled. Corpus check: within
          [obs_start + 10 s, obs_start + 482 s] for the central 90%
          of frames (frames are queued and downlinked in-pass);
          every parsed frame's timestamp falls in the satellite's
          2026-07..2026-11 operating window.
      - id: seq_counter
        size: 3
        doc: |
          24-bit little-endian frame sequence counter, shared across
          all types: nondecreasing in timestamp order in 1415/1415
          adjacent corpus pairs; same-type neighbours step +1/+2
          because types interleave on the one counter.
      - id: status_block
        type: status_block
      - id: body
        type:
          switch-on: >-
            _parent.info_type_peek == 0xa0 and
            (_io.size - _io.pos) < 114 ? 0xfe : _parent.info_type_peek
          cases:
            0x8c: body_8c
            0x8d: body_8d
            0x8e: body_8e
            0x8f: body_8f
            0x93: body_opaque
            0xa0: body_a0
            0xa2: body_a2
            0xb4: body_opaque
            0xb6: body_b6
            _: body_opaque
        doc: |
          The 0xfe case is the one corpus A0 frame truncated by the
          demodulator to 46 bytes: too short to reach the status
          slot at info offset 124, so its body stays opaque.
  status_block:
    doc: |
      9-byte status block at info offsets 9..17, constant shape in
      every long frame: 00 80, six analog bytes (three int16-class
      values, semantics unresolved), trailing 0x0f.
    seq:
      - id: flag0
        contents: [0x00]
      - id: flag1
        contents: [0x80]
      - id: analog
        size: 6
      - id: tail
        contents: [0x0f]
  body_opaque:
    seq:
      - id: data
        size-eos: true
  body_8c:
    doc: |
      Type 0x8C (164 B). Six int16le temperature-class channels at
      info offsets 90..101 (corpus ranges 1258..2183 raw, i.e.
      12.6..21.8 in 0.01-degree units); two further int16 channels
      at info 140/142. Channel assignment unpublished.
    seq:
      - id: pre
        size: 72
      - id: temp_channels
        type: s2le
        repeat: expr
        repeat-expr: 6
      - id: rest
        size-eos: true
  body_8d:
    doc: |
      Type 0x8D (161 B). Eight int32le raw channels at info offsets
      22..53 (corpus ranges within +/-93038; magnetometer / reaction
      wheel raw class - assignment unpublished), a small counter
      (1..16) at info offset 98, rest opaque.
    seq:
      - id: pre
        size: 4
      - id: int_channels
        type: s4le
        repeat: expr
        repeat-expr: 8
      - id: rest
        size-eos: true
  body_8e:
    doc: |
      Type 0x8E (151 B), ADCS float block (interior opaque here).
      The final two bytes are a duplicated-byte tail pair (equal in
      193/225 corpus frames; 13 distinct values) - a tail counter
      whose exact semantics are unresolved.
    seq:
      - id: data
        size: _io.size - _io.pos - 2
      - id: tail_pair
        size: 2
  body_8f:
    doc: |
      Type 0x8F (156 B), EPS frame. Nine (voltage mV, current mA)
      uint16le pairs at info offsets 66..101: corpus proof - in
      220/221 frames all nine voltages fall in 2500..5500 mV
      (channels read ~3.3 V and ~5.0 V rails). Pre-EPS region and
      the post-EPS tail remain opaque.
    seq:
      - id: pre
        size: 48
      - id: eps_channels
        type: eps_pair
        repeat: expr
        repeat-expr: 9
      - id: rest
        size-eos: true
  eps_pair:
    seq:
      - id: voltage_mv
        type: u2le
      - id: current_ma
        type: u2le
  body_a0:
    doc: |
      Type 0xA0 (187 B), payload/status frame. An 8-byte ASCII
      status slot at info offsets 124..131 rotates through log
      fragments: 'NOV:358 ' (103), 'PROC:416' (38), 'W: STIM:' (5),
      'E: TC:28' (5), 'PROC:400' (1), 'AURIG:38' (1), 'AURIG:29' (1)
      of 156 corpus frames. Rest opaque (binary record stream).
    seq:
      - id: pre
        size: 106
      - id: status_slot
        size: 8
      - id: rest
        size-eos: true
  body_a2:
    doc: |
      Type 0xA2 (156 B), orbit/attitude frame. Mission-elapsed
      seconds (float32le, tracks the header timestamp at slope 1),
      then ECI position (m) and velocity (m/s) - corpus proof:
      |r| in [6.5e6, 7.2e6] m and |v| in [7000, 8100] m/s in
      160/161 frames - three small angular-rate-class floats, and
      a unit vector (|v| = 1 in 160/161 frames).
    seq:
      - id: pre
        size: 69
      - id: met_seconds
        type: f4le
      - id: position_m
        type: f4le
        repeat: expr
        repeat-expr: 3
      - id: velocity_mps
        type: f4le
        repeat: expr
        repeat-expr: 3
      - id: angular_rates
        type: f4le
        repeat: expr
        repeat-expr: 3
      - id: unit_vector
        type: f4le
        repeat: expr
        repeat-expr: 3
      - id: rest
        size-eos: true
  body_b6:
    doc: |
      Type 0xB6 (180 B), geodetic-payload record frame. Three
      18-byte records follow the common header, each opening with
      a u32le Unix timestamp within 180 s of the header timestamp
      (34/34 corpus frames); record interiors and the frame tail
      (which carries two near-identical 16-byte blocks) are opaque.
    seq:
      - id: records
        type: b6_record
        repeat: expr
        repeat-expr: 3
      - id: rest
        size-eos: true
  b6_record:
    seq:
      - id: timestamp
        type: u4le
      - id: data
        size: 14
