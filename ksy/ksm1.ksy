meta:
  id: ksm1
  title: KSM1 (Kleos Scouting Mission) housekeeping beacon protocol
  license: CC0-1.0
  endian: be
  encoding: ASCII
doc: |
  Shared telemetry protocol of the four KSM1 satellites (Kleos Space /
  GomSpace 6U CubeSats, NORAD 46912/46914/46906/46907), downlinked as
  FSK AX.100 Mode 5 at 9600 baud around 401 MHz and published as
  demodulated payloads by the SatNOGS Network. Reverse engineered from
  the public archives, Nov 2026 (estate lane ksm1-decoder-crack-20261119).

  Frame = 4-byte CSP header + KSM packet + CRC-32C (Castagnoli,
  reflected poly 0x82F63B78, init/xorout 0xFFFFFFFF) stored big-endian
  over all preceding bytes. CRC validates 100% of complete frames in
  every corpus; the only CRC failures are truncated demod files.

  The packet header carries a 3-byte message id: a per-spacecraft
  unit byte (KSM1-A 0x65, B 0x66, D 0x67, C 0x68 - sequential in
  letter order) followed by a shared 2-byte message code. Four
  messages are known, emitted in a ~10 s burst cadence sharing one
  onboard timestamp (big-endian Unix seconds; the OBC clocks ran
  ~+9200 s ahead of UTC in the Nov 2026 corpus window):
    code b2 12  family 3, len-code 20, 179 B - ADCS/platform float block
    code 76 ee  family 2, len-code 10, 142 B - multi-record block
    code fb c3  family 1, len-code 11, 206 B - power/int block A
    code 4f 05  family 1, len-code 12, 207 B - power/int block B
             (contains an embedded second sub-block repeating
              the msg-id tail 4f 05 + the burst timestamp at offset 104)
seq:
  - id: csp_header
    size: 4
    doc: |
      CSP (CubeSat Space Protocol) header of the AX.100 bearer.
      Identical bytes 83 67 80 01 on all four KSM1 satellites
      (constellation-common). Bytes 2-3 (80 01) are also shared with
      the Suomi 100 AX.100 corpus; bytes 0-1 differ per constellation.
  - id: pkt_version
    type: u1
    doc: Constant 0x01 in all corpora.
  - id: body_len_code
    type: u1
    doc: |
      Per-message code (20/11/12/10); total frame length is a pure
      function of this byte within each message (family base + code).
  - id: msg_family
    type: u1
    doc: Message family 1, 2 or 3.
  - id: reserved_0
    type: u1
    doc: Constant 0x00.
  - id: msg_id
    size: 3
    doc: |
      Message identifier: byte 0 is the spacecraft unit id
      (A 0x65, B 0x66, D 0x67, C 0x68); bytes 1-2 are the shared
      message code (b2 12 / 76 ee / fb c3 / 4f 05, see header doc).
  - id: timestamp
    type: u4
    doc: Burst timestamp, big-endian Unix seconds, OBC clock.
  - id: reserved_1
    type: u1
    doc: Constant 0x00.
  - id: body
    size: _io.size - 20
    type:
      switch-on: msg_family
      cases:
        1: body_family1
        2: body_family2
        3: body_family3
        _: body_opaque
  - id: crc32c
    type: u4
    doc: |
      CRC-32C (Castagnoli) over all preceding bytes, big-endian.
      Verify externally; Kaitai does not compute CRC-32C natively.
types:
  body_opaque:
    seq:
      - id: data
        size-eos: true
  body_family3:
    doc: |
      179 B frame, 159 B body. Two timestamped blocks of subtype 0x04
      sharing the burst timestamp (block 2 timestamp at frame offset
      127 equals the header timestamp in 156/157 A-corpus frames).
    seq:
      - id: block_type
        type: u1
        doc: Constant 0x04.
      - id: scalar_a
        type: f4
        doc: 7.4..18.3, coarsely quantized (low bits mostly zero).
      - id: vec_a
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: 3-axis vector, components in approx [-71..377].
      - id: vec_b
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: Second 3-axis vector, similar ranges to vec_a.
      - id: int_channels
        type: f4
        repeat: expr
        repeat-expr: 6
        doc: |
          Six integer-valued floats, 0..~630 (currents/counts class;
          stored as float32 but always whole numbers).
      - id: int16_block
        type: s2
        repeat: expr
        repeat-expr: 6
        doc: Six small signed int16 values (offsets 69..80).
      - id: vec_c
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: |
          Three floats with all components in [-0.30..0.56] -
          unit-vector / quaternion-vector-part class.
      - id: small_floats
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: Three tiny floats, approx [-0.0012..0.0010], few distinct values.
      - id: temperature_like
        type: f4
        doc: 18.3..29.6 - board-temperature class value.
      - id: reserved_2
        size: 8
        doc: All zero.
      - id: const_50
        type: f4
        doc: |
          Per-satellite constant: 50.0 on KSM1-A/B/C, 0.0 on KSM1-D.
      - id: block2_preamble
        size: 6
        doc: Constant bytes 01 01 3f 01 aa 92.
      - id: timestamp2
        type: u4
        doc: Second block timestamp; equals header timestamp.
      - id: reserved_3
        type: u1
        doc: Constant 0x00.
      - id: block2_type
        type: u1
        doc: Constant 0x04, same subtype as block 1.
      - id: block2_reserved
        size: 5
        doc: All zero.
      - id: block2_const_2
        type: u1
        doc: Constant 0x02.
      - id: block2_reserved_2
        type: u2
        doc: Constant 0x0000.
      - id: block2_const_50
        type: u1
        doc: Constant 0x32 (50).
      - id: block2_reserved_3
        type: u1
        doc: Constant 0x00.
      - id: block2_unknown_byte
        type: u1
        doc: Single varying byte (frame offset 143).
      - id: block2_floats
        type: f4
        repeat: expr
        repeat-expr: 5
        doc: Five small floats at offsets 144..163, approx [-0.12..0.12].
      - id: block2_const_tail
        size: 3
        doc: Constant bytes 01 02 0b.
      - id: block2_tail
        size: 8
        doc: Final 8 body bytes (offsets 167..174), semantics unknown.
  body_family2:
    doc: |
      142 B frame, 122 B body. Multi-record block: the header
      timestamp repeats at frame offsets 45 and 107 (sub-records
      stamped with the burst time), while the record at offset 35
      carries a different, earlier timestamp (stored-record time).
    seq:
      - id: block_type
        type: u1
        doc: Constant 0x01.
      - id: block_subtype
        type: u1
        doc: Constant 0x01.
      - id: reserved_0
        type: u2
        doc: Constant 0x0000.
      - id: record_a
        size: 14
        doc: |
          Offsets 20..33. Sparse record: varying bytes at 20, 22;
          byte 28 in {0,4}; byte 32 in {2,4}; byte 33 constant 0x07.
      - id: record_b_lead
        type: u1
        doc: Offset 34, small varying value (top 0x8e/0x9a).
      - id: record_b_timestamp
        type: u4
        doc: |
          Offsets 35..38. A timestamp that is NOT the burst time -
          stored-record / event time.
      - id: reserved_1
        type: u1
        doc: Constant 0x00.
      - id: record_b_flag
        type: u1
        doc: 0 or 1.
      - id: record_b_data
        size: 2
      - id: record_b_const
        size: 2
        doc: Constant bytes f2 07.
      - id: record_c_timestamp
        type: u4
        doc: Offsets 45..48; equals the header (burst) timestamp.
      - id: reserved_2
        type: u1
        doc: Constant 0x00.
      - id: record_c_type
        type: u1
        doc: Constant 0x05.
      - id: record_c_data
        size: 50
        doc: |
          Offsets 51..100. Mixed record: 0xff marker bytes at 51 and
          55, constant 0x02 at 58, constant block 01 33 b1 15 09 at
          70..74, boolean pair at 78/79, constant 0x01 at 88.
          Internal field semantics unresolved.
      - id: const_id_block
        size: 6
        doc: |
          Per-satellite constant block: a unique 4-byte prefix plus
          the common suffix aa 6b (A 3aa8215caa6b, B 3ce160f7aa6b,
          C 39efc4e0aa6b, D 3cdd6febaa6b).
      - id: record_d_timestamp
        type: u4
        doc: Offsets 107..110; equals the header (burst) timestamp.
      - id: reserved_3
        type: u1
        doc: Constant 0x00.
      - id: record_d_type
        type: u1
        doc: Constant 0x01.
      - id: record_d_reserved
        size: 6
        doc: All zero.
      - id: record_d_float
        type: f4
        doc: Small float at offsets 119..122, approx 0.05..0.23.
      - id: record_d_int16s
        type: s2
        repeat: expr
        repeat-expr: 4
        doc: Four int16 at offsets 123..130, small values 0..7.
      - id: record_d_count
        type: u1
        doc: Offset 131; 2 or 3.
      - id: record_d_byte
        type: u1
        doc: Offset 132, varying byte.
      - id: record_d_const_5
        type: u1
        doc: Offset 133; constant 0x05.
      - id: record_d_tail
        size: 4
        doc: High-entropy 4 bytes at offsets 134..137, semantics unknown.
  body_family1:
    doc: |
      Family 1 has two messages. Len-code 11 (msg 65 fb c3, 206 B):
      block type 0x0c, an int16-rich region at offsets 17..50, two
      small floats at 51 and 55 (approx 0.19..0.22), flag bytes and
      long zero runs; a constant 6a ac pair at offsets 105..106.
      Len-code 12 (msg 65 4f 05, 207 B): block type 0x0e, plus an
      embedded second sub-block at offset 104 repeating the msg-id
      tail (4f 05), the burst timestamp (offset 106), 0x00 and
      subtype 0x0f, followed by small int16 data. Internal field
      semantics of family 1 are only partially resolved; the body is
      therefore modelled as header + opaque remainder, with the
      proven sub-block anchor exposed for len-code 12.
    seq:
      - id: block_type
        type: u1
        doc: 0x0c for len-code 11, 0x0e for len-code 12.
      - id: data
        size-eos: true
