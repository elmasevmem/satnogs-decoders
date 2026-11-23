meta:
  id: pixl1
  title: PIXL-1 (CubeL / OSIRIS4CubeSat, NORAD 47448) CSP downlink packets
  license: CC0-1.0
  endian: be
  encoding: ASCII
doc: |
  PIXL-1 (DLR/Tesat CubeL, a.k.a. OSIRIS4CubeSat, launched 2021-01-24)
  is a GomSpace-platform 3U CubeSat operated by DLR GSOC. Its UHF
  downlink (400.575 MHz, MSK AX.100 Mode 5) carries CSP (CubeSat Space
  Protocol) v1 packets, published as demodulated payloads by the
  SatNOGS Network. Reverse engineered from the public archive,
  Nov 2026 (estate lane pixl1-decoder-crack-20261119).

  Every packet is: 4-byte CSP v1 header + payload + optional
  CRC-32C (Castagnoli, reflected poly 0x82F63B78, init/xorout
  0xFFFFFFFF) over the PAYLOAD ONLY (header excluded), stored
  big-endian. The CRC is the CSP trailer (the header CRC flag is set
  in every packet). Some stations' demod chains strip the trailer,
  so most packet types appear in the archive in two lengths differing
  by exactly 4 bytes; the stripped form is a byte-exact prefix of the
  CRC form. In the full 2021-2026 SatNOGS archive (284,274 files),
  105,394 frames carry a trailer that validates as CRC-32C over the
  payload. Kaitai does not compute CRC-32C natively; verify
  externally.

  Conversations seen on the downlink: the housekeeping beacon
  stream (node 1 -> node 30 port 30), CSP service replies (1-byte payloads from
  nodes 1/4/5), a time packet (payload ff 06 + u32 seconds + u32
  nanoseconds), the ADCS (node 4) parameter-directory service on
  port 7, a small ADCS port-20 packet, and a large RDP-flagged
  file-transfer plane between the satellite and ground nodes
  27/28 (payload opaque here). The beacon stream shares its
  11-byte packet header and its 16-bit message codes (0xb212,
  0x76ee) with the GomSpace telemetry format independently mapped
  by the estate for the KSM1 constellation; message bodies are
  operator-specific. Files shorter than a CSP header (1-3 byte
  demod fragments) are routed to a fragment body.

  Beacon packet header (payload bytes 0..10): version 0x01, a
  length code (total packet length is a pure function of it), a
  family byte, constant 0x01, unit byte 0x7d (constant for this
  single satellite; the KSM1 units carry 0x65..0x68), a 16-bit
  message code, and a big-endian Unix-seconds timestamp from the
  onboard clock (kept close to UTC in the 2026 corpus window).
seq:
  - id: packet
    type:
      switch-on: "_io.size < 4 ? 0 : 1"
      cases:
        0: fragment
        1: csp_packet
types:
  fragment:
    doc: |
      Demod fragment shorter than a CSP header (1-3 bytes in the
      corpus; the 1-byte form is the payload byte of a service
      reply whose header the demod chain dropped). Not a packet.
    seq:
      - id: data
        size-eos: true
  csp_packet:
    seq:
      - id: csp_header
        type: csp_header
      - id: body
        type:
          switch-on: kind
          cases:
            1: beacon_packet
            2: param_directory
            3: param_reply
            4: time_packet
            5: adcs_port20_packet
            6: service_reply
            7: session_packet
            8: rdp_segment
            _: opaque_body
      - id: crc32c
        type: u4
        if: _io.size - _io.pos == 4
        doc: |
          CRC-32C over the payload (everything after the 4-byte CSP
          header), big-endian. Present only in the unstripped archive
          form; see the file doc.
    instances:
      kind:
        value: |
          csp_header.dst == 30 and csp_header.dport == 30 and csp_header.sport == 0 and _io.size >= 15 ? 1 :
          csp_header.src == 4 and csp_header.sport == 7 ? (_io.size == 5 or _io.size == 9 ? 3 : (_io.size == 192 or _io.size == 196 ? 2 : 0)) :
          csp_header.sport == 0 and csp_header.dport != 30 and (_io.size == 14 or _io.size == 18) ? 4 :
          csp_header.src == 4 and csp_header.sport == 20 and (_io.size == 10 or _io.size == 14) ? 5 :
          csp_header.src == 2 or csp_header.src == 7 ? 7 :
          csp_header.flags == 3 ? (_io.size >= 9 ? 8 : 0) :
          _io.size == 5 or _io.size == 9 ? 6 : 0
  csp_header:
    seq:
      - id: prio
        type: b2
      - id: src
        type: b5
      - id: dst
        type: b5
      - id: dport
        type: b6
      - id: sport
        type: b6
      - id: reserved
        type: b4
      - id: flags
        type: b4
        doc: Bit 0 (LSB) is the CRC flag; set in every corpus packet.
  opaque_body:
    seq:
      - id: data
        size-eos: true
  service_reply:
    doc: |
      One-byte service reply (payload 0x00 from nodes 1 and 5;
      the ADCS port-7 replies carry 0x01/0x03 and are routed to
      param_reply instead). Emitted from CSP port 1 (and port 9 on
      node 5) to ephemeral ground ports during contacts.
    seq:
      - id: reply_code
        type: u1
  param_reply:
    doc: One-byte reply from the ADCS parameter service (port 7).
    seq:
      - id: reply_code
        type: u1
        doc: Observed values 0x01 and 0x03.
  time_packet:
    doc: |
      Time packet, emitted by nodes 1 and 4 from port 0: lead byte
      0xff, a subtype byte (0x06 = time; 0x04 seen once, semantics
      unknown), then two u32s. For subtype 0x06 they are Unix
      seconds and nanoseconds - the nanoseconds value is < 1e9 in
      every corpus frame, which is the decisive statistic for this
      reading; the seconds/nanoseconds reading is proven for
      subtype 0x06 only.
    seq:
      - id: magic
        contents: [0xff]
      - id: subtype
        type: u1
        doc: 0x06 = time packet. 0x04 observed once (2023).
      - id: seconds
        type: u4
        doc: Unix seconds, onboard clock (subtype 0x06).
      - id: nanoseconds
        type: u4
  adcs_port20_packet:
    doc: |
      Small packet from the ADCS (node 4) port 20: a lead byte
      (0x4b in most frames, 0x0b in one), a second byte that is
      0x00 in all but one corpus frame, then 4 varying bytes.
      Semantics unknown.
    seq:
      - id: lead_byte
        type: u1
      - id: byte_1
        type: u1
        doc: 0x00 in all but one corpus frame.
      - id: unknown
        size: 4
  session_packet:
    doc: |
      Traffic from satellite nodes 2 (CSP port 8) and 7 (port 9)
      addressed to ground node 28. First identified in a July 2026
      contact cluster (node 2 emitting 34 B packets and 139 B data
      chunks, node 7 small structured packets); the full-archive
      census shows node 2/7 session traffic across the mission.
      All carry the standard payload CRC-32C trailer when
      unstripped; the payload is opaque here - this is a
      payload-session protocol, not housekeeping telemetry, and is
      censused rather than mapped.
    seq:
      - id: data
        size-eos: true
  rdp_segment:
    doc: |
      CSP packet with header flags 0x03 (CRC + RDP bits). In the
      full archive this is the satellite's file-transfer plane:
      tens of thousands of packets between the satellite's nodes
      and ground nodes 27/28, whose payloads carry file names and
      file data (images, .zip/.dat bundles) for the laser-terminal
      mission. The first 5 payload bytes are read as an RDP header
      (libcsp RDP header size); the remainder is opaque here -
      censused, not mapped. (A two-frame June 2026 instance of
      this shape, from node 1 port 9 to node 28, was the first
      one identified.)
    seq:
      - id: rdp_header
        size: 5
      - id: data
        size-eos: true
  param_directory:
    doc: |
      The ADCS parameter directory, served by node 4 from CSP port 7
      in pages of 9 fixed 20-byte records plus an 8-byte trailer
      (192-byte packets, 196 with the CRC trailer; the grammar
      routes the directory by this exact size, because other
      node-4 port-7-shaped session traffic shares the header).
      Each record describes one parameter of a single table that
      tiles offsets 0..245 (28 parameters in the 2026 corpus):
      [offset u16][type u8][element size u8][count u8][0x00]
      [name, 14 bytes, NUL-padded]. Consecutive offsets chain by
      size*count, with gaps only where the following parameter's
      natural alignment requires them (the table is a serialised C
      struct). Trailer: [u32 byte offset of this page within the
      serialised directory (0/180/360/540)][u32 total directory
      size = 560]. Type codes seen: 0x0d = 4-byte (float class),
      0x01 = 2-byte, 0x00/0x04 = 1-byte, 0x0e = string (size 70,
      the two TLE lines), 0x10 = 1-byte (teme2eci mode).
    seq:
      - id: records
        type: param_record
        repeat: until
        repeat-until: _io.size - _io.pos <= 12
      - id: page_offset
        type: u4
      - id: total_size
        type: u4
  param_record:
    seq:
      - id: offset
        type: u2
      - id: type_code
        type: u1
      - id: elem_size
        type: u1
      - id: count
        type: u1
      - id: reserved
        type: u1
      - id: name
        size: 14
        doc: |
          Parameter name, NUL-padded ASCII in genuine directory
          pages (kept as raw bytes so a demod-corrupted page still
          parses).
  beacon_packet:
    seq:
      - id: version
        type: u1
        doc: Constant 0x01.
      - id: len_code
        type: u1
        doc: |
          Message length code; the total packet length is a pure
          function of this byte (10->212, 11->118, 20->183, 21->109,
          22->206, 23->200, 24->134, 25->161, 26->101, 27->119,
          28->187, 31->171, 41->75; lengths without the optional
          CRC trailer). Code 41 (75 B) never carries a CRC trailer
          in the corpus.
      - id: family
        type: u1
      - id: reserved_0
        type: u1
        doc: Constant 0x01.
      - id: unit
        type: u1
        doc: Constant 0x7d for PIXL-1.
      - id: msg_code
        type: u2
        doc: |
          Message code: 0xb212 (len-codes 20/21/24/25/27/28),
          0x76ee (10/26), 0xc76e (11), 0x9b85 (23), 0xed93 (22),
          0x4846 (31), 0x8c3b (41). Codes 0xb212 and 0x76ee are
          shared with the KSM1 constellation's GomSpace telemetry
          dictionary.
      - id: timestamp
        type: u4
        doc: |
          Onboard clock, Unix seconds. The clock is disciplined to
          UTC only loosely: per-year medians against observation
          start run from -3583 s (2021) to +44 s (2026), with a
          tail of passes up to ~8 hours behind.
      - id: reserved_1
        type: u1
        doc: Constant 0x00.
      - id: body
        type:
          switch-on: body_kind
          cases:
            20: beacon_type20_body
            _: beacon_opaque_body
    instances:
      body_kind:
        value: "len_code == 20 and (_io.size == 183 or _io.size == 187) ? 20 : 0"
        doc: |
          The field-mapped type-20 body applies only at the type's
          canonical total lengths (183 stripped / 187 with CRC);
          a len-code-20 frame at any other length is a truncated or
          foreign frame and its body stays opaque.
  beacon_opaque_body:
    doc: |
      Beacon bodies not yet mapped at field level. Known internal
      structure from the corpus analysis (frame offsets of copies of
      the header timestamp): type 10 (212 B) blocks stamped at 47
      and 105; type 11 (118 B) no repeated stamp, fixed zero tail
      with two u32 values of 26; type 22 (206 B) stamps at 152 and
      168; type 23 (200 B) stamps at 107 and 170, body mostly
      constant; type 26 (101 B) block chain stamped at 25 (header
      time minus 1 s), 47, 61 and 75 with 4e 44 and b2 12 block
      markers; type 28 (187 B, family 2, code 0xb212) shares
      type 20's block-type byte but NOT its layout (the timestamp
      copies at 127/138 do not repeat; a constant u32 sits at 138
      instead) and is emitted on a 300 s cadence within passes
      in 2021;
      types 21/24/25/27/31/41 block-mapped only, unmapped at field
      level.
    seq:
      - id: data
        size-eos: true
  beacon_type20_body:
    doc: |
      Len-code 20 / code 0xb212, 183 B packet (167 B body). Two
      timestamped blocks of subtype 0x04; the layout parallels the
      KSM1 family-3 body with PIXL-1-specific constants (preamble
      01 01 3b 01 4e 44, constant float -50.0, an extra timestamp
      copy at frame offset 138, floats at 156..175, tail
      01 02 02). Offsets in field docs are frame offsets.
    seq:
      - id: block_type
        type: u1
        doc: Frame offset 16. Constant 0x04.
      - id: scalar_a
        type: f4
        doc: |
          Offset 17. Coarsely quantized float (low mantissa byte
          always zero), -11.5..28.9 over the full corpus.
      - id: vec_a
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: Offsets 21..32. 3-axis vector, components -519.6..673.6.
      - id: vec_b
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: Offsets 33..44. Second 3-axis vector, components -515.8..491.4.
      - id: int_channels
        type: f4
        repeat: expr
        repeat-expr: 6
        doc: |
          Offsets 45..68. Six integer-valued floats (whole numbers
          stored as float32), 0..609, mostly 0.0 in the 2026 window.
      - id: int16_block
        type: s2
        repeat: expr
        repeat-expr: 6
        doc: Offsets 69..80. Six small signed int16 values.
      - id: vec_c
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: |
          Offsets 81..92. Three floats, -10.7..16.0 over the full
          corpus but unit-magnitude (-0.60..0.97) in the 2026
          window - unit-vector / quaternion-vector-part class,
          era-limited.
      - id: small_floats
        type: f4
        repeat: expr
        repeat-expr: 3
        doc: Offsets 93..104. Three tiny floats, |x| <= 0.0134.
      - id: temperature_like
        type: f4
        doc: Offset 105. -1.7..37.0 over the full corpus.
      - id: reserved_2
        size: 8
        doc: Offsets 109..116. All zero.
      - id: const_pm50
        type: f4
        doc: Offset 117. Always exactly +50.0 or -50.0 (sign varies).
      - id: block2_preamble
        size: 6
        doc: Offsets 121..126. Constant bytes 01 01 3b 01 4e 44.
      - id: timestamp2
        type: u4
        doc: |
          Offset 127. Block 2's own timestamp; equals the header
          timestamp in 95.9% of canonical frames.
      - id: reserved_3
        type: u1
        doc: Offset 131. Constant 0x00.
      - id: block2_type
        type: u1
        doc: Offset 132. Constant 0x04.
      - id: block2_reserved
        size: 2
        doc: Offsets 133..134. All zero.
      - id: block2_const_2
        type: u1
        doc: Offset 135. Constant 0x02.
      - id: block2_const_aa92
        size: 2
        doc: Offsets 136..137. Constant bytes aa 92.
      - id: timestamp3
        type: u4
        doc: |
          Offset 138. Equals the header timestamp in 99.4% of
          canonical frames.
      - id: block3_reserved_0
        type: u1
        doc: Offset 142. Constant 0x00.
      - id: block3_type
        type: u1
        doc: Offset 143. Constant 0x04.
      - id: block3_reserved
        size: 6
        doc: Offsets 144..149. All zero.
      - id: block3_const_2
        type: u1
        doc: Offset 150. Constant 0x02.
      - id: block3_reserved_1
        type: u1
        doc: Offset 151. Constant 0x00.
      - id: count_a
        type: u2
        doc: Offset 152. Counter-class values, 0..95 over the full corpus.
      - id: count_b
        type: u2
        doc: Offset 154. Counter-class values, 5..351 over the full corpus.
      - id: block2_floats
        type: f4
        repeat: expr
        repeat-expr: 5
        doc: |
          Offsets 156..175. Five floats, -4.04..3.90 over the full
          corpus (much narrower in the 2026 window).
      - id: const_tail
        size: 3
        doc: Offsets 176..178. Constant bytes 01 02 02.
      - id: reserved_tail
        size: 4
        doc: Offsets 179..182. All zero.
