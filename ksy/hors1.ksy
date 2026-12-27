---
meta:
  id: hors1
  title: Hors 1 (Khors-1) 38k4 telemetry frame
  endian: le
  license: AGPL-3.0-or-later
doc-ref: https://github.com/z2labs/SatHunter-SDR/blob/main/docs/HORS.md
doc: |
  Hors 1 (NORAD 57188, Bauman MSTU), 435.300 MHz, FSK 38400 bd. Format worked out from
  received frames (HA7DCD, 2026-12), no official description is known.

  A frame is 97 bytes: a count (0 - 8), that many 12-byte messages, then 0xAA filler. The CRC-16
  is already removed. A message is a 32-bit id and 8 data bytes (it looks like CAN with extended
  ids). Longer blocks are sent as pairs of messages: a header message (block name, offset) and a
  data message (up to 8 bytes at that offset). A closing pair carries CRC-32 and length.
  The fields of the 105-byte block "72 2F 54 72" of node 0x11 are named here when they lie
  within one data message.

  A block is spread over several messages and frames, so the same value sits in another message
  from frame to frame. The block_xx instances below find it; a frame without it omits the field.

  :field nof_messages: nof_messages
  :field clock_unix: block_00.unix_time
  :field messages_sent: block_30.messages_sent
  :field vector_a_x: block_38.vector_a_x
  :field vector_a_y: block_38.vector_a_y
  :field vector_a_z: block_40.vector_a_z
  :field rate_x_raw: block_40.rate_x_raw
  :field rate_y_raw: block_40.rate_y_raw
  :field rate_z_raw: block_40.rate_z_raw
  :field vector_b_x: block_40.vector_b_x
  :field vector_b_y: block_40.vector_b_y
  :field vector_b_z: block_40.vector_b_z
  :field temp_1: block_48.temp_1
  :field temp_2: block_48.temp_2
  :field temp_3: block_48.temp_3
  :field temp_4: block_48.temp_4
  :field temp_5: block_48.temp_5
  :field temp_7: block_50.temp_7
  :field temp_8: block_50.temp_8
  :field time_year: block_time.year
  :field time_month: block_time.month
  :field time_day: block_time.day
  :field time_hour: block_time.hour
  :field time_minute: block_time.minute
  :field time_second: block_time.second
seq:
  - id: nof_messages
    type: u1
    valid:
      max: 8
  - id: messages
    type: message(_index)
    size: 12
    repeat: expr
    repeat-expr: nof_messages
  - id: filler
    size-eos: true
instances:
  idx_00:
    value: |
        nof_messages > 0 and messages[0].kind == 100 ? 0
        : nof_messages > 1 and messages[1].kind == 100 ? 1
        : nof_messages > 2 and messages[2].kind == 100 ? 2
        : nof_messages > 3 and messages[3].kind == 100 ? 3
        : nof_messages > 4 and messages[4].kind == 100 ? 4
        : nof_messages > 5 and messages[5].kind == 100 ? 5
        : nof_messages > 6 and messages[6].kind == 100 ? 6
        : nof_messages > 7 and messages[7].kind == 100 ? 7 : -1
    doc: index of the message that holds the bytes 0x00 - 0x07 of the block, -1 = not in this frame
  block_00:
    value: messages[idx_00].payload.as<chunk_00>
    if: idx_00 >= 0
  idx_30:
    value: |
        nof_messages > 0 and messages[0].kind == 148 ? 0
        : nof_messages > 1 and messages[1].kind == 148 ? 1
        : nof_messages > 2 and messages[2].kind == 148 ? 2
        : nof_messages > 3 and messages[3].kind == 148 ? 3
        : nof_messages > 4 and messages[4].kind == 148 ? 4
        : nof_messages > 5 and messages[5].kind == 148 ? 5
        : nof_messages > 6 and messages[6].kind == 148 ? 6
        : nof_messages > 7 and messages[7].kind == 148 ? 7 : -1
    doc: index of the message that holds the bytes 0x30 - 0x37 of the block, -1 = not in this frame
  block_30:
    value: messages[idx_30].payload.as<chunk_30>
    if: idx_30 >= 0
  idx_38:
    value: |
        nof_messages > 0 and messages[0].kind == 156 ? 0
        : nof_messages > 1 and messages[1].kind == 156 ? 1
        : nof_messages > 2 and messages[2].kind == 156 ? 2
        : nof_messages > 3 and messages[3].kind == 156 ? 3
        : nof_messages > 4 and messages[4].kind == 156 ? 4
        : nof_messages > 5 and messages[5].kind == 156 ? 5
        : nof_messages > 6 and messages[6].kind == 156 ? 6
        : nof_messages > 7 and messages[7].kind == 156 ? 7 : -1
    doc: index of the message that holds the bytes 0x38 - 0x3f of the block, -1 = not in this frame
  block_38:
    value: messages[idx_38].payload.as<chunk_38>
    if: idx_38 >= 0
  idx_40:
    value: |
        nof_messages > 0 and messages[0].kind == 164 ? 0
        : nof_messages > 1 and messages[1].kind == 164 ? 1
        : nof_messages > 2 and messages[2].kind == 164 ? 2
        : nof_messages > 3 and messages[3].kind == 164 ? 3
        : nof_messages > 4 and messages[4].kind == 164 ? 4
        : nof_messages > 5 and messages[5].kind == 164 ? 5
        : nof_messages > 6 and messages[6].kind == 164 ? 6
        : nof_messages > 7 and messages[7].kind == 164 ? 7 : -1
    doc: index of the message that holds the bytes 0x40 - 0x47 of the block, -1 = not in this frame
  block_40:
    value: messages[idx_40].payload.as<chunk_40>
    if: idx_40 >= 0
  idx_48:
    value: |
        nof_messages > 0 and messages[0].kind == 172 ? 0
        : nof_messages > 1 and messages[1].kind == 172 ? 1
        : nof_messages > 2 and messages[2].kind == 172 ? 2
        : nof_messages > 3 and messages[3].kind == 172 ? 3
        : nof_messages > 4 and messages[4].kind == 172 ? 4
        : nof_messages > 5 and messages[5].kind == 172 ? 5
        : nof_messages > 6 and messages[6].kind == 172 ? 6
        : nof_messages > 7 and messages[7].kind == 172 ? 7 : -1
    doc: index of the message that holds the bytes 0x48 - 0x4f of the block, -1 = not in this frame
  block_48:
    value: messages[idx_48].payload.as<chunk_48>
    if: idx_48 >= 0
  idx_50:
    value: |
        nof_messages > 0 and messages[0].kind == 180 ? 0
        : nof_messages > 1 and messages[1].kind == 180 ? 1
        : nof_messages > 2 and messages[2].kind == 180 ? 2
        : nof_messages > 3 and messages[3].kind == 180 ? 3
        : nof_messages > 4 and messages[4].kind == 180 ? 4
        : nof_messages > 5 and messages[5].kind == 180 ? 5
        : nof_messages > 6 and messages[6].kind == 180 ? 6
        : nof_messages > 7 and messages[7].kind == 180 ? 7 : -1
    doc: index of the message that holds the bytes 0x50 - 0x57 of the block, -1 = not in this frame
  block_50:
    value: messages[idx_50].payload.as<chunk_50>
    if: idx_50 >= 0
  idx_time:
    value: |
        nof_messages > 0 and messages[0].kind == 2 ? 0
        : nof_messages > 1 and messages[1].kind == 2 ? 1
        : nof_messages > 2 and messages[2].kind == 2 ? 2
        : nof_messages > 3 and messages[3].kind == 2 ? 3
        : nof_messages > 4 and messages[4].kind == 2 ? 4
        : nof_messages > 5 and messages[5].kind == 2 ? 5
        : nof_messages > 6 and messages[6].kind == 2 ? 6
        : nof_messages > 7 and messages[7].kind == 2 ? 7 : -1
    doc: index of the message that holds the date and time message, -1 = not in this frame
  block_time:
    value: messages[idx_time].payload.as<date_time>
    if: idx_time >= 0
types:
  message:
    params:
      - id: idx
        type: s4
    seq:
      - id: node
        type: u1
      - id: id_low
        type: b1
        doc: bit 15, the lowest bit of the message type / CRC-8 / length field
      - id: channel
        type: b7
        doc: 0x3F with node 0x11, 0x3E with the others (meaning unknown)
      - id: is_data
        type: b1
        doc: bit 23, 1 on the data message of a block pair
      - id: id_high
        type: b7
      - id: reserved
        type: b4
      - id: sequence
        type: b4
        doc: the same in both messages of a pair, +1 per pair
      - id: payload
        size: 8
        type:
          switch-on: kind
          cases:
            1: block_header
            100: chunk_00
            148: chunk_30
            156: chunk_38
            164: chunk_40
            172: chunk_48
            180: chunk_50
            2: date_time
    instances:
      msg_type:
        value: '(id_high << 1) | (id_low ? 1 : 0)'
        doc: CRC-8 (block header), number of valid bytes (block data) or a message type
      has_header:
        value: 'is_data and idx > 0 and node == 0x11 and _parent.messages[idx - 1].node == 0x11 and not _parent.messages[idx - 1].is_data and _parent.messages[idx - 1].sequence == sequence'
      header:
        value: '_parent.messages[idx - 1].payload.as<block_header>'
        if: has_header
      kind:
        value: |
          node == 0x11 and not is_data ? 1 :
          node == 0x08 and not is_data and msg_type == 0x91 ? 2 :
          has_header and header.name == 0x72542f72 and header.offset < 0x70 ? 100 + header.offset : 0
  block_header:
    seq:
      - id: name
        type: u4
        doc: 0x72542F72 for the bytes 72 2F 54 72
      - id: offset
        type: u4
        doc: offset in the block, or the block's CRC-32 in the closing pair
  chunk_00:
    seq:
      - id: clock
        type: u4
        doc: "satellite clock, seconds since 2000-01-01 00:00:00 UTC"
      - id: unknown_04
        size: 4
    instances:
      unix_time:
        value: clock + 946684800
  chunk_30:
    seq:
      - id: unknown_30
        type: u4
      - id: messages_sent
        type: u4
        doc: messages sent down so far
  chunk_38:
    seq:
      - id: unknown_38
        type: u4
      - id: unknown_3c
        type: s1
        repeat: expr
        repeat-expr: 2
      - id: vector_a_x
        type: s1
        doc: unit vector x 100, x and y (z is in the next chunk); target unknown
      - id: vector_a_y
        type: s1
  chunk_40:
    seq:
      - id: vector_a_z
        type: s1
      - id: rate_x_raw
        type: s1
        doc: angular rate, 0.1 deg/s (likely)
      - id: rate_y_raw
        type: s1
      - id: rate_z_raw
        type: s1
      - id: vector_b_x
        type: s1
        doc: unit vector x 100 in body axes; target unknown
      - id: vector_b_y
        type: s1
      - id: vector_b_z
        type: s1
      - id: unknown_47
        type: u1
  chunk_48:
    seq:
      - id: unknown_48
        size: 3
      - id: temp_1
        type: s1
        doc: deg C (likely), -128 = no sensor
      - id: temp_2
        type: s1
      - id: temp_3
        type: s1
      - id: temp_4
        type: s1
      - id: temp_5
        type: s1
  chunk_50:
    seq:
      - id: temp_6
        type: s1
      - id: temp_7
        type: s1
      - id: temp_8
        type: s1
      - id: unknown_53
        size: 5
  date_time:
    doc: node 0x08, type 0x91
    seq:
      - id: year
        type: u1
        doc: since 2000
      - id: month
        type: u1
      - id: day
        type: u1
      - id: hour
        type: u1
      - id: minute
        type: u1
      - id: second
        type: u1
      - id: unknown
        size: 2
