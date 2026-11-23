meta:
  id: aistechsat2
  title: AISTECHSAT-2 (NORAD 43768) demodulated downlink frame
  license: CC0-1.0
  endian: be
  ks-version: '0.10'
doc: |
  One demodulated AISTECHSAT-2 downlink frame as stored in the SatNOGS
  Network observation archive (demoddata). The radio link layers
  (FSK AX.100 Mode 5: ASM+Golay sync, CCSDS randomization, RS(255,223))
  are already stripped by the demodulator. What remains is:
  CSP v1 header (4 B) + CCSDS TM transfer frame header (5 B) + one
  CCSDS Space Packet + TM trailer (0, 2 or 6 B depending on the
  demodulator chain's output form). Space Packet application data:
  APID 1 / APID 2 carry a PUS-style secondary header - service 3
  subtype 25 (TM[3,25]) housekeeping reports (the five documented
  beacons with structure IDs 1..5 per Aistech doc
  81000-Platform_Operations_SW V1.0 via AMSAT-EA, plus undocumented
  structure IDs), or, on APID 1, payload data packets tagged with the
  fixed type bytes 0x97 0x26 in the service/subtype positions.
  APID 0 carries a bare CDS time packet. The Space Packet error
  control field is a Fletcher-16 (mod 255) checksum: the residue over
  the complete packet including the check field is zero.
seq:
  - id: csp_header
    type: csp_header
  - id: tm_header
    type: tm_header
  - id: space_packet
    type: space_packet
  - id: tm_trailer
    type: tm_trailer
types:
  csp_header:
    seq:
      - id: priority
        type: b2
      - id: source
        type: b5
      - id: destination
        type: b5
      - id: dest_port
        type: b6
      - id: source_port
        type: b6
      - id: reserved
        type: b4
      - id: hmac_flag
        type: b1
      - id: xtea_flag
        type: b1
      - id: rdp_flag
        type: b1
      - id: crc_flag
        type: b1
  tm_header:
    doc: |
      Observed constant bytes 00 11 .. 00 0e in every corpus frame:
      version 0, spacecraft_id 1, virtual_channel_id 0, ocf_flag 1
      (the published document states SCID 1 / VCID 1; the flown bytes
      give VCID 0 under the standard CCSDS slicing). frame_count
      increments by 1 per transmitted frame (modulo 256).
      vc_frame_count is constant 0x00 in every corpus frame.
    seq:
      - id: version
        type: b2
      - id: spacecraft_id
        type: b10
      - id: virtual_channel_id
        type: b3
      - id: ocf_flag
        type: b1
      - id: frame_count
        type: u1
      - id: vc_frame_count
        type: u1
      - id: data_field_status
        type: u1
  space_packet:
    seq:
      - id: version
        type: b3
      - id: type
        type: b1
      - id: sec_hdr_flag
        type: b1
      - id: apid
        type: b11
      - id: seq_flags
        type: b2
      - id: seq_count
        type: b14
      - id: data_length
        type: u2
        doc: Octets in the data field minus 1 (CCSDS convention).
      - id: data_field
        type:
          switch-on: apid
          cases:
            1: pus_packet
            2: pus_packet
            0: time_packet
            _: raw_data_field
  raw_data_field:
    seq:
      - id: data
        size: _parent.data_length + 1
  time_packet:
    doc: |
      APID 0, no secondary header: a bare CCSDS CDS timestamp
      (days since 1970-01-01 UTC, milliseconds of day) + PEC.
    seq:
      - id: time_day
        type: u2
      - id: time_ms_of_day
        type: u4
      - id: pec
        type: u2
  pus_packet:
    doc: |
      PUS-style secondary header (13 B total) followed by a body and
      the packet error control field. service_type 3 /
      service_subtype 25 is a TM[3,25] housekeeping report;
      service_type 0x97 with subtype 0x26 is the fixed tag of the
      payload data packet (not a PUS service assignment).
    seq:
      - id: pus_version_flags
        type: u1
        doc: 0x10 in housekeeping packets; 0x10 or 0x1f in payload packets.
      - id: service_type
        type: u1
      - id: service_subtype
        type: u1
      - id: body
        type:
          switch-on: service_type
          cases:
            3: hk_body
            151: payload_body
            _: raw_body
  raw_body:
    seq:
      - id: data
        size: _parent._parent.data_length + 1 - 5
      - id: pec
        type: u2
  hk_body:
    seq:
      - id: message_counter
        type: u2
      - id: destination_id
        type: u2
        doc: 1000 in every corpus frame.
      - id: time_day
        type: u2
        doc: CCSDS CDS day segment, days since 1970-01-01 UTC.
      - id: time_ms_of_day
        type: u4
        doc: CCSDS CDS millisecond-of-day segment.
      - id: structure_id
        type: u2
        doc: |
          Housekeeping structure ID (called beacon ID in the
          published document for the five periodic structures 1..5).
      - id: params
        type:
          switch-on: '_parent._parent.apid == 1 ? structure_id : 0'
          cases:
            1: beacon_obc
            2: beacon_eps
            3: beacon_ttc_gssb
            4: beacon_aocs
            5: beacon_temperatures
            _: raw_hk_params
      - id: pec
        type: u2
        doc: |
          Packet error control: Fletcher-16 (mod 255) check field.
          The Fletcher residue over the complete Space Packet
          (primary header + data field including this field) is zero.
    instances:
      params_size:
        value: _parent._parent.data_length + 1 - 17
  raw_hk_params:
    seq:
      - id: data
        size: _parent.params_size
  payload_body:
    doc: |
      Payload data packet body (tag 0x97 0x26): the same counter /
      destination / CDS time fields as the housekeeping body, a
      constant zero field, then a variable-length payload zone of
      target-report records (ASCII identifiers, Unix timestamps and
      floating-point values are visible in the zone; the record
      grammar is not published and is not modelled here).
    seq:
      - id: message_counter
        type: u2
      - id: destination_id
        type: u2
        doc: 1000 in every corpus frame.
      - id: time_day
        type: u2
      - id: time_ms_of_day
        type: u4
      - id: reserved_zero
        type: u2
      - id: payload_zone
        size: _parent._parent.data_length + 1 - 17
      - id: pec
        type: u2
        doc: Fletcher-16 (mod 255) check field; packet residue is zero.
  tm_trailer:
    doc: |
      Trailer length depends on the demodulator chain's output form:
      absent (rare), 2 B (short form, first field only) or 6 B (full
      form, three fields). In the full form, fields 1-2 are 0x0000 in
      every corpus frame; the final field is an unidentified per-frame
      value (not a CRC-16 of any polynomial over any standard span,
      not a CRC-32 fold, not Fletcher/sum - excluded exhaustively).
    seq:
      - id: trailer_field_1
        type: u2
        if: _io.size - _io.pos >= 2
      - id: trailer_field_2
        type: u2
        if: _io.size - _io.pos == 4
      - id: trailer_final_field
        type: u2
        if: _io.size - _io.pos == 2
  beacon_obc:
    doc: Beacon ID 1 - OBC (params zone 119 B).
    seq:
      - id: boot_cause
        type: u4
      - id: boot_count
        type: u2
      - id: clock
        type: u4
        doc: On-board clock, Unix seconds.
      - id: curflash
        type: s2
      - id: fs_mounted
        type: u1
      - id: ram_image
        type: s1
      - id: temp_a
        type: s2
        doc: x0.1 degC.
      - id: temp_b
        type: s2
        doc: x0.1 degC.
      - id: ticks
        type: u4
      - id: mag_x
        type: f4
      - id: mag_y
        type: f4
      - id: mag_z
        type: f4
      - id: memfree
        type: u4
      - id: bufferfree
        type: u4
      - id: uptime
        type: u4
      - id: gyro_x
        type: f4
      - id: gyro_y
        type: f4
      - id: gyro_z
        type: f4
      - id: gyro_temp
        type: f4
      - id: flash_total
        type: s8
      - id: flash_used
        type: s8
      - id: flash_free
        type: s8
      - id: gpio_test
        type: u1
      - id: gpio_sw
        type: u1
      - id: gpio_pwr
        type: u1
      - id: om_state
        type: u1
      - id: sw_version
        type: str
        size: 27
        encoding: ASCII
        doc: |
          Published table says string[32]; the flown build
          (v3.0.0-avr32-20180914-1606, identical in every corpus frame)
          occupies 27 B including the NUL pad.
      - id: op_tr_conn
        type: u1
      - id: op_tr_conn_active
        type: s1
  beacon_eps:
    doc: Beacon ID 2 - EPS (params zone 129 B).
    seq:
      - id: output_off_delta
        type: u2
        repeat: expr
        repeat-expr: 8
      - id: output_on_delta
        type: u2
        repeat: expr
        repeat-expr: 8
      - id: wdt_csp_pings_left
        type: u1
        repeat: expr
        repeat-expr: 2
      - id: bootcause
        type: u1
      - id: cursun
        type: u2
      - id: curin
        type: u2
        repeat: expr
        repeat-expr: 3
      - id: curout
        type: u2
        repeat: expr
        repeat-expr: 6
      - id: cursys
        type: u2
      - id: temp
        type: u2
        repeat: expr
        repeat-expr: 6
      - id: battmode
        type: u1
      - id: pptmode
        type: u1
      - id: counter_boot
        type: u4
      - id: latchup
        type: u2
        repeat: expr
        repeat-expr: 6
      - id: counter_wdt_csp
        type: u4
        repeat: expr
        repeat-expr: 2
      - id: counter_wdt_gnd
        type: u4
      - id: counter_wdt_i2c
        type: u4
      - id: output
        type: u1
        repeat: expr
        repeat-expr: 8
      - id: wdt_gnd_time_left
        type: u4
      - id: wdt_i2c_time_left
        type: u4
      - id: vbatt
        type: u2
      - id: vboost_v
        type: u2
        repeat: expr
        repeat-expr: 3
      - id: wdtcspc
        type: u1
        repeat: expr
        repeat-expr: 2
  beacon_ttc_gssb:
    doc: Beacon ID 3 - TTC and GSSB (params zone 74 B).
    seq:
      - id: gssb_nx_reboot_count
        type: u1
      - id: gssb_nx_current_state
        type: u1
      - id: gssb_nx_antenna_state
        type: u1
      - id: gssb_nx_attempts_total
        type: u2
      - id: gssb_ny_reboot_count
        type: u1
      - id: gssb_ny_current_state
        type: u1
      - id: gssb_ny_antenna_state
        type: u1
      - id: gssb_ny_attempts_total
        type: u2
      - id: gssb_px_reboot_count
        type: u1
      - id: gssb_px_current_state
        type: u1
      - id: gssb_px_antenna_state
        type: u1
      - id: gssb_px_attempts_total
        type: u2
      - id: gssb_py_reboot_count
        type: u1
      - id: gssb_py_current_state
        type: u1
      - id: gssb_py_antenna_state
        type: u1
      - id: gssb_py_attempts_total
        type: u2
      - id: ttc_temp_brd
        type: s2
        doc: x0.1 degC.
      - id: ttc_last_rferr
        type: s2
        doc: Hz.
      - id: ttc_last_rssi
        type: s2
        doc: dBm.
      - id: ttc_tot_rx_bytes
        type: u4
      - id: ttc_rx_bytes
        type: u4
      - id: ttc_tot_rx_count
        type: u4
      - id: ttc_rx_count
        type: u4
      - id: ttc_tot_tx_bytes
        type: u4
      - id: ttc_tx_bytes
        type: u4
      - id: ttc_tot_tx_count
        type: u4
      - id: ttc_tx_count
        type: u4
      - id: ttc_temp_pa
        type: s2
        doc: x0.1 degC.
      - id: ttc_boot_cause
        type: u4
      - id: ttc_bgnd_rssi
        type: s2
        doc: dBm.
      - id: ttc_active_conf
        type: u1
      - id: ttc_boot_count
        type: u2
      - id: ttc_last_contact
        type: u4
      - id: ttc_tx_duty
        type: u1
  beacon_aocs:
    doc: Beacon ID 4 - AOCS/ADCS (params zone 85 B).
    seq:
      - id: extmag_valid
        type: u1
      - id: extmag_x
        type: f4
      - id: extmag_y
        type: f4
      - id: extmag_z
        type: f4
      - id: gps_pos_dev_x
        type: f4
      - id: gps_pos_dev_y
        type: f4
      - id: gps_pos_dev_z
        type: f4
      - id: gps_pos_x
        type: f4
      - id: gps_pos_y
        type: f4
      - id: gps_pos_z
        type: f4
      - id: gps_valid
        type: u1
      - id: gyro_valid
        type: u1
      - id: gyro_x
        type: f4
      - id: gyro_y
        type: f4
      - id: gyro_z
        type: f4
      - id: mag_x
        type: f4
      - id: mag_y
        type: f4
      - id: mag_z
        type: f4
      - id: mag_valid
        type: u1
      - id: status_run
        type: s1
      - id: acs_mode
        type: s1
      - id: ads_mode
        type: s1
      - id: ephem_mode
        type: s1
      - id: bdot_detumb
        type: u1
      - id: boot_cause
        type: u4
      - id: boot_count
        type: u2
      - id: curgssb1
        type: u2
      - id: curgssb2
        type: u2
      - id: curpower
        type: u2
        doc: P_AOCS_CURPWM in the published table.
      - id: curgps
        type: u2
      - id: curwde
        type: u2
  beacon_temperatures:
    doc: Beacon ID 5 - Temperatures (params zone 92 B).
    seq:
      - id: suns_temp_px
        type: f4
      - id: suns_temp_nx
        type: f4
      - id: suns_temp_py
        type: f4
      - id: suns_temp_ny
        type: f4
      - id: suns_temp_pz
        type: f4
      - id: not_used_1
        type: f4
      - id: extmag_temp
        type: f4
      - id: fss_temp_px
        type: f4
      - id: fss_temp_nx
        type: f4
      - id: fss_temp_py
        type: f4
      - id: fss_temp_ny
        type: f4
      - id: fss_temp_pz
        type: f4
      - id: not_used_2
        type: f4
      - id: not_used_3
        type: f4
      - id: not_used_4
        type: f4
      - id: gyro_temp
        type: f4
      - id: aocs_temp_a
        type: s2
        doc: x0.1 degC.
      - id: aocs_temp_b
        type: s2
        doc: x0.1 degC.
      - id: eps_temp
        type: s2
        repeat: expr
        repeat-expr: 6
      - id: obc_temp_a
        type: s2
        doc: x0.1 degC.
      - id: obc_temp_b
        type: s2
        doc: x0.1 degC.
      - id: obc_gyro_temp
        type: f4
      - id: ttc_temp_brd
        type: s2
        doc: x0.1 degC.
      - id: ttc_temp_pa
        type: s2
        doc: x0.1 degC.
