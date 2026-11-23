meta:
  id: object_e_69101_datazone_v2
  title: OBJECT E (NORAD 69101) — data-zone record types, v2 (residue attack 2)
  license: CC-BY-4.0
  endian: be
doc: |
  Second extension grammar for the 206-byte data zone of OBJECT E,
  lane object-e-residue-20261121 (2026-11-21). Supersedes the type
  definitions of object_e_69101_datazone.ksy (attack 1) where noted;
  REC-A and REC-C are unchanged except REC-C's note below. The mirror
  validator (scripts/validate_residue.py in the lane directory) scans
  every frame and asserts every constant corpus-wide; all counts are
  over the 1,549 standard frames.

  What attack 2 changed:
  - REC-B is a FAMILY, not a single record (see rec_b_generalised).
  - REC-C's final byte is proven to select among exactly six stored
    87-byte blocks that differ ONLY in that byte (126 canonical
    instances, 6 distinct strings, single differing position +86).
  - Seven new types: REC-D, REC-E, REC-F, REC-G, REC-H, REC-I and the
    Nov-9 composites REC-J1 / REC-J2.
  - Frames carrying at least one identified block: 387 -> 833 of
    1,549. Identified zone bytes: 8.7% -> 17.8%. Residue: 48.9% ->
    43.9% (much of the new coverage is the zero fields of the new
    records, which attack 1 counted as fill).

  REC-D (core 21 bytes + 4-byte trailer): a distinctive constant core
  566e11d9568d1691567f166256ad165556bb1685 followed by 000000 and an
  index byte in {1..6} (census 1x12, 2x7, 3x36, 4x19, 5x3, 6x5 — the
  same value set as REC-C's final byte). 82 instances in 82 frames
  across all passes Nov 1-16. The core is preceded by a long zero
  field: >=42 zero bytes in 67 instances, exactly 66 in 53 — the
  record's full span is zero-padded and its left edge is set by the
  preceding content, so the type is defined by core + trailer and
  the validator masks the measured zero run (capped at 66) + 25.

  REC-E (20 bytes): a skeleton record 0000 ??03 ???? 0000 00?? 00??
  7f00 7700 3200 0c12 with exactly three field tuples corpus-wide,
  one per pass group: (ca, 3bdc, 1d, 6b) x67 on Nov 9, (b0, 392a,
  04, 43) x51 on Nov 8, (ae, 3678, 06, 53) x26 on Nov 7 — 144
  instances in 144 frames.

  REC-F (24 bytes): ffff7e07ffffffff213f82-headed record, 125
  anchor occurrences, 117 full-span instances in 117 frames across
  10 observations. Variable slots: +11 (0 x97, 1 x21, 2 x4, 3 x2),
  +13 (0x32 '2' x71, 0x31 '1' x53 among anchors), +16 (04 x64,
  06 x58), +21 (live byte).

  REC-G (69 bytes): a table record — a 40-byte grid of byte pairs
  whose second members sit in the 0x0d80 class (0x7f..0x84 low bytes
  with +-1 jitter, i.e. live values in fixed slots), an 11-byte
  transition, and an 18-byte tail ending 0101085cff5ba02080
  00000000. The table anchor 0d80000b0d83 and the tail anchor sit at
  a fixed +40 offset in all 26 co-occurring pairs. 59 tail anchors,
  39 instances pass all 37 derived constants over the full span.

  REC-H (24 bytes): 0000 00?? 0000 73?? ad7b ???? 0a94 .... in two
  perfectly-correlated subtypes — alpha (x93): 73a9 ad7b 89d8 0a94
  0401, +17=08; beta (x71): 73f9 ad7b 5e85 0a94 0f0c, +17=00. 164
  pattern occurrences, 158 validated in 158 frames. Byte +3 is a
  live byte (values 144-194); +16..+22 are live bytes.

  REC-I (70 bytes): a near-fully-constant stored block — header
  07f1 07f0 00c9 00c8, a zero field, 010022 at +35, a single live
  byte at +45 (even values 186-252, each seen exactly twice — the
  two-station duplicate pairs), zeros to +69. 64 anchors = 47 full
  instances + 17 zone-edge truncations, ZERO in-span failures.

  REC-J1 / REC-J2 (Nov 9 passes only): two mutually exclusive
  stored composites at fixed internal geometry. J1 (76-byte span):
  core 2aa82aad2da62c52 at +0 and a float-bearing core
  3f470fc7bf0289d93e9d561bbe4f21e33e at exactly +52 (25/25 shared
  frames); the bytes between are live float-class material
  (f32be values incl. a near-unit quaternion candidate
  0.779, -0.509, 0.307, -0.204 — semantics unproven). 35 anchors,
  23 pass all 32 derived constants. J2 (65-byte span): cores
  5085654f81f0a0d011 at +0, c8ffe6fd002110403a at +10 (33/33),
  25533283be at +24 (33/33); 33 anchors, 27 pass all 57 derived
  constants. J1 and J2 never co-occur.
types:
  rec_b_generalised:
    doc: |
      Attack 1's REC-B keyed on the exact Nov-9 float bytes and saw
      59 anchors. The structural anchor — 4ad2 at +20, zero f32 at
      +24, 90.0f (42b40000) at +36 — finds 147 anchors in 109 frames
      across 10 observations (Nov 1-15); 99 align fully in-zone and
      all 99 satisfy: 20 zero bytes of head, f32@+40 = 90.0 +
      f32@+44 exactly. The (radius, inclination) pair takes eight
      values, constant within a pass group, radius spanning
      6,892,042..6,905,330 m (~13 km band, consistent with an
      osculating orbit radius at successive epochs); the largest
      group (6,892,042, 97.584) x39 is NOT the Nov-9 group — attack
      1's constants describe one epoch of the family. Definition
      below is the aligned form; the validator asserts the anchor,
      the zero head/f32 slots and the 90+x relation.
    seq:
      - id: zeros_0_19
        size: 20
        contents: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
      - id: radius_f32_20
        type: f4
        doc: Anchor bytes 4a d2 at +20..+21; value varies per epoch (see doc).
      - id: zero_f32_24
        type: f4
        valid:
          eq: 0.0
      - id: incl_f32_28
        type: f4
        doc: 97.561..97.592 across groups.
      - id: f32_32
        type: f4
        doc: Per-group value (25.263..39.053).
      - id: f32_36
        type: f4
        valid:
          eq: 90.0
        doc: 90.0 in all 99 aligned instances — part of the structural anchor.
      - id: live_f32_40
        type: f4
        doc: Equals 90.0 + live_f32_44 in 99/99 aligned instances.
      - id: live_f32_44
        type: f4
      - id: zero_f32_48
        type: f4
        valid:
          eq: 0.0
      - id: f32_52
        type: f4
      - id: tail_56_65
        size: 10
  rec_d:
    seq:
      - id: core
        contents: [0x56, 0x6e, 0x11, 0xd9, 0x56, 0x8d, 0x16, 0x91,
                   0x56, 0x7f, 0x16, 0x62, 0x56, 0xad, 0x16, 0x55,
                   0x56, 0xbb, 0x16, 0x85]
        doc: Preceded by a zero field (>=42 bytes in 67 of 82 instances; not part of the type).
      - id: trailer_zeros
        contents: [0x00, 0x00, 0x00]
      - id: index_u8
        type: u1
        doc: Values 1-6 only (census in the type doc above).
  rec_e:
    seq:
      - id: zeros_0_1
        contents: [0x00, 0x00]
      - id: field_u8_2
        type: u1
        doc: ca (Nov 9) / b0 (Nov 8) / ae (Nov 7) — constant per pass group.
      - id: const_3
        contents: [0x03]
      - id: field_u16_4
        type: u2
        doc: 3bdc / 392a / 3678, paired with field_u8_2.
      - id: zeros_6_8
        contents: [0x00, 0x00, 0x00]
      - id: field_u8_9
        type: u1
        doc: 1d / 04 / 06, paired as above.
      - id: zero_10
        contents: [0x00]
      - id: field_u8_11
        type: u1
        doc: 6b / 43 / 53, paired as above.
      - id: const_tail_12_19
        contents: [0x7f, 0x00, 0x77, 0x00, 0x32, 0x00, 0x0c, 0x12]
  rec_f:
    seq:
      - id: head_0_10
        contents: [0xff, 0xff, 0x7e, 0x07, 0xff, 0xff, 0xff, 0xff,
                   0x21, 0x3f, 0x82]
      - id: var_u8_11
        type: u1
        doc: 0 x97, 1 x21, 2 x4, 3 x2 (anchor census).
      - id: zero_12
        contents: [0x00]
      - id: var_u8_13
        type: u1
        doc: 0x32 ('2') x71 / 0x31 ('1') x53 among anchors.
      - id: const_14_15
        contents: [0x01, 0x02]
      - id: var_u8_16
        type: u1
        doc: 04 x64 / 06 x58 among anchors.
      - id: const_17_20
        contents: [0x01, 0x00, 0x00, 0x00]
      - id: var_u8_21
        type: u1
        doc: Live byte.
      - id: zeros_22_23
        contents: [0x00, 0x00]
  rec_g:
    doc: |
      Shape-level definition (constants are sparse in the table
      region; the mirror validator asserts the 37 constant positions
      over the 69-byte span). Table pairs: second bytes in the
      0x0d80 class with +-1 low-byte jitter.
    seq:
      - id: table_0_39
        size: 40
        doc: 20 byte pairs; pair second bytes ~0x0d80-class values in fixed slots.
      - id: transition_40_50
        size: 11
      - id: tail_51_68
        size: 18
        doc: Ends with 01 01 08 5c ff 5b a0 20 80 00 00 00 00 (the tail anchor).
  rec_h:
    seq:
      - id: zeros_0_2
        contents: [0x00, 0x00, 0x00]
      - id: live_u8_3
        type: u1
        doc: Live byte, values 144-194.
      - id: zeros_4_5
        contents: [0x00, 0x00]
      - id: const_6
        contents: [0x73]
      - id: subtype_u8_7
        type: u1
        doc: a9 (alpha, x93) / f9 (beta, x71) — subtype-correlated, see below.
      - id: magic_8_9
        contents: [0xad, 0x7b]
      - id: subtype_10_11
        size: 2
        doc: 89 d8 (alpha) / 5e 85 (beta).
      - id: const_12_13
        contents: [0x0a, 0x94]
      - id: subtype_14_15
        size: 2
        doc: 04 01 (alpha) / 0f 0c (beta, +15 also 0b x6).
      - id: live_16
        type: u1
      - id: subtype_u8_17
        type: u1
        doc: 08 (alpha) / 00 (beta).
      - id: live_18_20
        size: 3
      - id: const_21
        contents: [0x08]
      - id: live_22
        type: u1
        doc: Clustered near b4 (180).
      - id: const_23
        contents: [0x05]
  rec_i:
    seq:
      - id: head_0_7
        contents: [0x07, 0xf1, 0x07, 0xf0, 0x00, 0xc9, 0x00, 0xc8]
      - id: zeros_8_33
        size: 26
        contents: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
      - id: const_34_36
        contents: [0x01, 0x00, 0x22]
      - id: zeros_37_44
        size: 8
        contents: [0, 0, 0, 0, 0, 0, 0, 0]
      - id: live_u8_45
        type: u1
        doc: "The type's only variable byte: even values 186-252, each exactly twice."
      - id: zeros_46_69
        size: 24
        contents: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  rec_j1:
    doc: |
      Signature-level definition: two exact cores at fixed +52
      geometry inside a 76-byte span; the inter-core region is live
      float-class material asserted only at the 32 constant
      positions the validator derived.
    seq:
      - id: core_a_0_7
        contents: [0x2a, 0xa8, 0x2a, 0xad, 0x2d, 0xa6, 0x2c, 0x52]
      - id: live_region_8_51
        size: 44
      - id: core_b_52_68
        contents: [0x3f, 0x47, 0x0f, 0xc7, 0xbf, 0x02, 0x89, 0xd9,
                   0x3e, 0x9d, 0x56, 0x1b, 0xbe, 0x4f, 0x21, 0xe3, 0x3e]
      - id: live_tail_69_75
        size: 7
  rec_j2:
    doc: |
      Signature-level definition over a 65-byte span starting 20
      bytes before core A: three exact cores at +20 (A), +30 (B,
      i.e. +10 from A) and +44 (C, +24 from A); a near-constant
      jitter byte 0x17+-2 between A and B; the validator asserts 57
      constant positions.
    seq:
      - id: prefix_0_19
        size: 20
      - id: core_a_20_28
        contents: [0x50, 0x85, 0x65, 0x4f, 0x81, 0xf0, 0xa0, 0xd0, 0x11]
      - id: jitter_u8_29
        type: u1
        doc: 16-19, modal 17.
      - id: core_b_30_38
        contents: [0xc8, 0xff, 0xe6, 0xfd, 0x00, 0x21, 0x10, 0x40, 0x3a]
      - id: mid_39_43
        size: 5
        contents: [0x16, 0x24, 0xa2, 0x9f, 0x00]
        doc: Constant in all 33 anchor occurrences.
      - id: core_c_44_48
        contents: [0x25, 0x53, 0x32, 0x83, 0xbe]
      - id: live_tail_49_64
        size: 16
