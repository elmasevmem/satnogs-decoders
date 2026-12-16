# VENDORED COPY — merged-decoder-20261120. One mechanical fix vs the
# lane original (~/workspace/wren/object-e-20261119/object_e_69101.ksy):
# ksc 0.11 rejects `contents` combined with an explicit `type`, so the
# three typed constant fields (header_word, const_0x32, reserved_13)
# use `valid: {eq: ...}` instead — semantically identical constraints.
# The lane original was never ksc-compiled (mirror-parser validated).
meta:
  id: objecte69101
  title: OBJECT E (NORAD 69101) — 223-byte downlink frame
  license: CC-BY-4.0
  endian: be
doc: |
  Fixed-length 223-byte frame harvested from the public SatNOGS Network
  demoddata archive for NORAD 69101 ("OBJECT E"), transmitter
  hy9BYssLQDsmjXnbsAJtsd (401.500 MHz, FSK 9600). All 600+ archived frames
  are exactly 223 bytes and share the 0x5F41 header word.

  Framing (community gr-satellites YAML by PE0SAT, LibreSpace thread
  "Analysing unknown Satellites", 2026-11-04): CCSDS Reed-Solomon,
  RS basis dual, RS interleaving depth 1, CCSDS scrambler. The 223 bytes
  here are the post-RS data unit.

  Header parse follows the CCSDS TM primary header bit layout:
  version (2 bits) = 01, spacecraft ID (10 bits) = 500, virtual
  channel ID (3 bits) = 0, spare (1 bit) = 1.

  IMPORTANT SEMANTIC NOTES (estate RE, 2026-11-19, corpus of 5 passes /
  3 epochs, Nov 9-16 2026):
  * frame_class (byte 2) is constant within a pass and takes the
    values 0x00, 0x14, 0x15, 0x1B in the corpus — a mode/page
    discriminator, NOT an interleaved stream ID. The same value can
    recur in different passes (0x15 on two distinct passes).
  * vc_frame_count_raw (bytes 2-4 read as one 24-bit field) does NOT
    increment like a CCSDS frame counter. Within a pass its low 16 bits
    (analog_primary, bytes 3-4) jitter inside a narrow band
    (per-pass bands observed: ~36.5k / ~33.8k / ~64.9k / ~52.1k) — it
    behaves as a 16-bit analog measurement, not a counter.
  * analog_coarse (byte 9) is an exact linear rescale of
    analog_primary (per-pass coefficients, slopes 0.286-0.335; fit
    residual = pure rounding, |resid| <= 1 for 100% of frames in every
    multi-frame pass, cross-validated by two stations recording the
    2026-11-09 pass independently). The pair is one physical quantity
    telemetered twice at two resolutions. Physical identity UNKNOWN
    (candidate scalings include a bus voltage or current; the class
    may select which channel occupies this slot).
  * pass_constant (bytes 10-11) is constant within a pass and differs
    between passes (observed 0x0683 / 0x6F82 / 0xBE83 / 0x448C /
    0xFB8C), including between two passes sharing a frame_class.
  * No CRC-16 validates over any tested window (CCSDS FECF and the
    standard zoo): the trailing bytes are not a plain frame CRC.
  * The data zone is NOT a CCSDS space-packet zone (packet-walk test
    negative at every start offset) and has no fixed channel layout:
    it mixes zero-filled regions, float32-bearing records (values
    consistent with orbit/attitude state, e.g. 6.89e6 m class
    magnitudes, 1.0f components) and dense payload-like blobs at
    varying offsets.
seq:
  - id: header_word
    type: u2
    valid:
      eq: 0x5f41
    doc: CCSDS TM-style header word — version 01, SCID 500, VCID 0, spare 1.
  - id: frame_class
    type: u1
    doc: Mode/page discriminator; constant within a pass; observed 0x00, 0x14, 0x15, 0x1B (0x15 recurs across two distinct passes).
  - id: analog_primary
    type: u2
    doc: |
      16-bit BE narrow-band analog measurement (per-epoch band).
      Together with frame_class this is bytes 2-4, the nominal CCSDS
      frame-count field, which does not count in this corpus.
  - id: signaling_reserved
    size: 2
    contents: [0x00, 0x00]
    doc: Bytes 5-6. Byte 5 is the nominal CCSDS signaling byte (0 here).
  - id: fast_byte_7
    type: u1
    doc: High-entropy byte (92+ distinct values per epoch); function unknown.
  - id: subfield_8
    type: u1
    doc: Only values 0-3 observed; candidate high bits of a wider field with byte 7.
  - id: analog_coarse
    type: u1
    doc: Exact linear rescale of analog_primary (per-epoch coefficients).
  - id: pass_constant
    type: u2
    doc: Constant within a pass; observed 0x0683 / 0x6F82 / 0xBE83 / 0x448C / 0xFB8C across the five corpus passes.
  - id: const_0x32
    type: u1
    valid:
      eq: 0x32
    doc: Byte 12 — constant 50 in every frame of the corpus.
  - id: reserved_13
    type: u1
    valid:
      eq: 0
  - id: data_zone
    size: 206
    doc: |
      Bytes 14-219. Mixed content: zero-filled regions, float32-bearing
      records, dense payload-like blobs at varying offsets. No fixed
      layout proven; not a space-packet zone.
  - id: trailer_220_221
    size: 2
    doc: High-entropy bytes; not a CRC-16 under any tested variant.
  - id: trailer_final
    type: u1
    doc: Observed values only 0xA5 (fill/end marker candidate) or 0x09.
