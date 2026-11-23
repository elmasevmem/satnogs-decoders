meta:
  id: kineis1a
  title: KINEIS-1A (NORAD 60084) Mode U downlink frame, attack-2 structure
  endian: be
  bit-endian: be
  license: CC0-1.0
  ks-version: '0.10'
doc: |
  Second-generation grammar for the KINEIS-1A 400.657 MHz downlink frames
  archived by the SatNOGS community decoder, superseding the attack-1
  grammar (kineis_1a_downlink.ksy, 2026-11-19) whose byte@6 "type field +
  opaque body" model could not validate any checksum.

  Proven structure (attack 2, 2026-11-20/21; validator.py in the lane
  directory re-checks every claim against the full 652-frame corpus):

    [3-byte prefix c7 ea d8]
    [segment 1: 104-bit window | 21-bit BCH check | 1 parity bit]
    [segment 2: 106-bit window | 21-bit BCH check | 1 parity bit]
    [segment 3: 106-bit window | 21-bit BCH check | 1 parity bit]
    [2 zero tail bits]

  Segment count is selected by the type byte (segment-1 window byte 3,
  archived byte 6): type 4 -> 1 segment (19 B), type 9 -> 2 (35 B),
  types 13 and 24 -> 3 (51 B). In MAC coordinates (frame start = archived
  byte 3) the payload is 128 / 256 / 384 bits; 384 equals the Kinéis
  firmware's DL_FRM_BITLEN maximum (kns_srvc_common.h, libkineis).

  Error detection is the Kinéis MAC family's CRC-BCH construction,
  recovered from the open Arribada Kineis-stack firmware (libkineis.a,
  KNS_calcCrcBch32 and its kns_ff.o call sites): an MSB-first CRC,
  init 0, no reflection, no final XOR. The segment check is width 21,
  polynomial 0x26d9e3, computed over the segment window, stored in the
  next 21 bits, followed by one overall parity bit over
  (window + check) — an extended-BCH segment. Type 4 additionally
  carries an inner CRC-16 (poly 0x1021, init 0) over archived bits
  [48,105) with its check at [105,121), inside the segment-1 window;
  it is modelled in the `inner_crc16` instance docs but, like all CRCs,
  cannot be re-computed inside a Kaitai grammar — use validator.py.

  Corpus validation (652 complete frames, all frames incl. duplicates):
  type 4 seg1 BCH 261/262, parity 262/262, inner CRC-16 261/262;
  type 9 seg1 208/251, seg2 193/251; type 13 seg1 86/94, seg2 76/94,
  seg3 80/94; type 24 seg1 40/45, seg2 37/45, seg3 39/45. Failures
  concentrate in weak-signal observations and are predominantly
  explainable by 1-3 flipped bits in the archived demod output
  (syndrome classification in the attack-2 record); they are archive
  noise, not format variants.
seq:
  - id: prefix
    contents: [0xc7, 0xea, 0xd8]
    doc: |
      3-byte prefix rendered by the community decoder. Provenance
      (on-air sync remnant vs decoder convention) remains formally
      open, as in attack 1; the BCH-protected MAC frame starts
      immediately after it.
  - id: seg1
    type: segment_first
    doc: Segment 1 (always present), 126 bits.
  - id: seg2
    type: segment_next
    if: _io.size == 35 or _io.size == 51
    doc: Segment 2 (types 9, 13, 24), 128 bits.
  - id: seg3
    type: segment_next
    if: _io.size == 51
    doc: Segment 3 (types 13, 24), 128 bits.
  - id: tail_bits
    type: b2
    doc: Two zero bits closing the frame (652/652 frames).
instances:
  frame_type:
    pos: 6
    type: u1
    doc: |
      Message type byte = segment-1 window byte 3. Observed values
      4, 9, 13, 24 with 1, 2, 3, 3 segments respectively. The Kinéis
      stack reports four downlink message classes to the application
      (user beacon command, system beacon command, allcast, ack —
      kns_mac_evt.h KNS_MAC_DL_*); which type value maps to which
      class is NOT proven.
types:
  segment_first:
    seq:
      - id: window
        type: b8
        repeat: expr
        repeat-expr: 13
        doc: |
          104-bit protected window. Byte map (window-relative):
          bytes 0-2 constant 2c 00 00; byte 3 = frame type;
          byte 5 or 6 = 0x32 in types 4/9/13 (type 24 has variant
          byte 0x42/0x7c at byte 6); a slowly monotonic byte pair
          follows (attack-1 "slow byte": window byte 6 in type 4,
          window byte 7 in types 9/13 — plausibly the high byte of a
          16-bit counter; the firmware's DL message context carries a
          uint16 bc_mc field, correspondence unproven). Type 4 only:
          inner CRC-16 over window bits [24,81) (archived [48,105)),
          check at window bits [81,97) (archived [105,121)).
      - id: bch
        type: b21
        doc: |
          CRC-BCH check: MSB-first CRC-21, poly 0x26d9e3, init 0,
          over the window bits.
      - id: parity
        type: b1
        doc: Overall parity bit over (window + bch) — extended BCH.
  segment_next:
    seq:
      - id: window
        type: b8
        repeat: expr
        repeat-expr: 13
        doc: 106-bit protected window, first 104 bits as bytes.
      - id: window_tail
        type: b2
        doc: Final 2 bits of the 106-bit window.
      - id: bch
        type: b21
        doc: |
          CRC-BCH check: MSB-first CRC-21, poly 0x26d9e3, init 0,
          over the window bits.
      - id: parity
        type: b1
        doc: Overall parity bit over (window + bch) — extended BCH.
