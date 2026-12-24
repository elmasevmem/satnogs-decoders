---
meta:
  id: momiji
  title: CW, HK, CAM downlink, aprs
  endian: be
doc-ref: "https://cit-gardens.com/en/satellites/momiji/missions/"
# 2026-11-28, DL7NDR + DAIKI

# CW,HK,GMSK Telemetry 
doc: |
  :field cw_batt_v: momiji.type_check.cw_batt_v
  :field cw_batt_i: momiji.type_check.cw_batt_i
  :field cw_batt_t: momiji.type_check.cw_batt_t
  :field cw_bpb_t: momiji.type_check.cw_bpb_t
  :field cw_raw_i: momiji.type_check.cw_raw_i
  :field cw_lcl_5v0: momiji.type_check.cw_lcl_5v0
  :field cw_lcl_depant: momiji.type_check.cw_lcl_depant
  :field cw_lcl_compic: momiji.type_check.cw_lcl_compic
  :field cw_sap_minus_x: momiji.type_check.cw_sap_minus_x
  :field cw_sap_plus_y: momiji.type_check.cw_sap_plus_y
  :field cw_sap_minus_y: momiji.type_check.cw_sap_minus_y
  :field cw_sap_plus_z: momiji.type_check.cw_sap_plus_z
  :field cw_sap_minus_z: momiji.type_check.cw_sap_minus_z
  :field cw_reserve_cmd_counter: momiji.type_check.cw_reserve_cmd_counter
  :field cw_gmsk_cmd_counter: momiji.type_check.cw_gmsk_cmd_counter
  :field cw_kill_sw: momiji.type_check.cw_kill_sw
  :field cw_kill_counter: momiji.type_check.cw_kill_counter
  :field cw_boss_flag: momiji.type_check.cw_boss_flag
  :field cw_empty: momiji.type_check.cw_empty
  :field hk_header: momiji.type_check.hk_address.hk_header
  :field seconds: momiji.type_check.hk_address.seconds
  :field minutes: momiji.type_check.hk_address.minutes
  :field hours: momiji.type_check.hk_address.hours
  :field days: momiji.type_check.hk_address.days
  :field temp_plus_x: momiji.type_check.hk_address.temp_plus_x
  :field temp_minus_x: momiji.type_check.hk_address.temp_minus_x
  :field temp_plus_y: momiji.type_check.hk_address.temp_plus_y
  :field temp_minus_y: momiji.type_check.hk_address.temp_minus_y
  :field temp_plus_z_top: momiji.type_check.hk_address.temp_plus_z_top
  :field temp_minus_z: momiji.type_check.hk_address.temp_minus_z
  :field temp_plus_z_bottom: momiji.type_check.hk_address.temp_plus_z_bottom
  :field bpb_t: momiji.type_check.hk_address.bpb_t
  :field voltage_minus_x: momiji.type_check.hk_address.voltage_minus_x
  :field voltage_plus_y: momiji.type_check.hk_address.voltage_plus_y
  :field voltage_minus_y: momiji.type_check.hk_address.voltage_minus_y
  :field voltage_plus_z: momiji.type_check.hk_address.voltage_plus_z
  :field voltage_minus_z: momiji.type_check.hk_address.voltage_minus_z
  :field current_minus_x: momiji.type_check.hk_address.current_minus_x
  :field current_plus_y: momiji.type_check.hk_address.current_plus_y
  :field current_minus_y: momiji.type_check.hk_address.current_minus_y
  :field current_plus_z: momiji.type_check.hk_address.current_plus_z
  :field current_minus_z: momiji.type_check.hk_address.current_minus_z
  :field batt_t: momiji.type_check.hk_address.batt_t
  :field batt_v: momiji.type_check.hk_address.batt_v
  :field batt_i: momiji.type_check.hk_address.batt_i
  :field raw_v: momiji.type_check.hk_address.raw_v
  :field raw_i: momiji.type_check.hk_address.raw_i
  :field src_v: momiji.type_check.hk_address.src_v
  :field src_i: momiji.type_check.hk_address.src_i
  :field kill_status: momiji.type_check.hk_address.kill_status
  :field reset_raw_v: momiji.type_check.hk_address.reset_raw_v
  :field q3v3_1_i: momiji.type_check.hk_address.q3v3_1_i
  :field q3v3_2_i: momiji.type_check.hk_address.q3v3_2_i
  :field com_i: momiji.type_check.hk_address.com_i
  :field ant_dep_i: momiji.type_check.hk_address.ant_dep_i
  :field q5v0_i: momiji.type_check.hk_address.q5v0_i
  :field reset_raw_v_mon: momiji.type_check.hk_address.reset_raw_v_mon
  :field lcl_com: momiji.type_check.hk_address.lcl_com
  :field lcl_5v0: momiji.type_check.hk_address.lcl_5v0
  :field dcdc_fab: momiji.type_check.hk_address.dcdc_fab
  :field lcl_depant: momiji.type_check.hk_address.lcl_depant
  :field lcl_3v3_2: momiji.type_check.hk_address.lcl_3v3_2
  :field lcl_fab: momiji.type_check.hk_address.lcl_fab
  :field dcdc_5v0: momiji.type_check.hk_address.dcdc_5v0
  :field dcdc_3v3_2: momiji.type_check.hk_address.dcdc_3v3_2
  :field lcl_compic: momiji.type_check.hk_address.lcl_compic
  :field lcl_mainpic: momiji.type_check.hk_address.lcl_mainpic
  :field hk_empty: momiji.type_check.hk_address.hk_empty
  :field mp_reset_counter: momiji.type_check.hk_address.mp_reset_counter
  :field rssi: momiji.type_check.hk_address.rssi
  :field com_t: momiji.type_check.hk_address.com_t
  :field cmd_uplink_counter: momiji.type_check.hk_address.cmd_uplink_counter
  :field mis_ack: momiji.type_check.hk_address.mis_ack
  :field aprs_flash: momiji.type_check.hk_address.aprs_flash
  :field current_mis: momiji.type_check.hk_address.current_mis
  :field mis_counter: momiji.type_check.hk_address.mis_counter
  :field mis_crc: momiji.type_check.hk_address.mis_crc
  :field chibany_thumbnail_image_data: momiji.type_check.chibany_thumbnail_address.image_data
  :field chibany_main_image_data: momiji.type_check.chibany_main_address.image_data
  :field pollen_thumbnail_image_data: momiji.type_check.pollen_thumbnail_address.image_data
  :field pollen_main_image_data: momiji.type_check.pollen_main_address.image_data

seq:
  - id: momiji
    type: momiji_t

types:
  momiji_t:
    seq:
      - id: type_check
        type:
          switch-on: check
          cases:
            0x6d6f6d696a69206a: cw  # momiji j  # Satellite_name + space + callsign_first_char
            '0x94A662B29AB26094': gmsk  # JS1YMY0J  # gmsk_header
            _: aprs # everything else

    instances:
        check:
              type: u8
              pos: 0

  cw:
    seq:
      - id: satellite_name_and_callsign
        type: str
        size: 14
        encoding: ASCII
        valid: '"momiji js1yun "' # 6D6F6D696A69206A733179756E20
      - id: cw_batt_v
        type: u1
      - id: cw_batt_i
        type: u1
      - id: cw_batt_t
        type: u1
      - id: cw_bpb_t
        type: u1
      - id: cw_raw_i
        type: u1
      - id: cw_lcl_5v0
        type: b1
      - id: cw_lcl_depant
        type: b1
      - id: cw_lcl_compic
        type: b1
      - id: cw_sap_minus_x
        type: b1
      - id: cw_sap_plus_y
        type: b1
      - id: cw_sap_minus_y
        type: b1
      - id: cw_sap_plus_z
        type: b1
      - id: cw_sap_minus_z
        type: b1
      - id: cw_reserve_cmd_counter
        type: b4
      - id: cw_gmsk_cmd_counter
        type: b3
      - id: cw_kill_sw
        type: b1
      - id: cw_kill_counter
        type: b2
      - id: cw_boss_flag
        type: b1
      - id: cw_empty
        type: b5

  gmsk:
    seq:
      - id: gmsk_header
        size: 17

      - id: check_range
        type: u4

      - id: hk_address
        type: hk
        if: check_range >= 0x00080000 and check_range <= 0x02A7FFFF

      - id: chibany_thumbnail_address
        type: cam
        if: check_range >= 0x03821000 and check_range <= 0x03C20FFF

      - id: chibany_main_address
        type: cam
        if: check_range >= 0x03C22000 and check_range <= 0x04021FFF

      - id: pollen_thumbnail_address
        type: cam
        if: check_range >= 0x04424000 and check_range <= 0x04823FFF

      - id: pollen_main_address
        type: cam
        if: check_range >= 0x04825000 and check_range <= 0x04C24FFF

    types:
      hk:
        seq:
          - id: hk_header
            type: u1
          - id: seconds
            type: u1
          - id: minutes
            type: u1
          - id: hours
            type: u1
          - id: days
            type: u2
          - id: temp_plus_x
            type: u2
          - id: temp_minus_x
            type: u2
          - id: temp_plus_y
            type: u2
          - id: temp_minus_y
            type: u2
          - id: temp_plus_z_top
            type: u2
          - id: temp_minus_z
            type: u2
          - id: temp_plus_z_bottom
            type: u1
          - id: bpb_t
            type: u2
          - id: voltage_minus_x
            type: u2
          - id: voltage_plus_y
            type: u2
          - id: voltage_minus_y
            type: u2
          - id: voltage_plus_z
            type: u2
          - id: voltage_minus_z
            type: u2
          - id: current_minus_x
            type: u1
          - id: current_plus_y
            type: u1
          - id: current_minus_y
            type: u1
          - id: current_plus_z
            type: u1
          - id: current_minus_z
            type: u1
          - id: batt_t
            type: u1
          - id: batt_v
            type: u1
          - id: batt_i
            type: u2
          - id: raw_v
            type: u1
          - id: raw_i
            type: u2
          - id: src_v
            type: u1
          - id: src_i
            type: u2
          - id: kill_status
            type: u1
          - id: reset_raw_v
            type: u1
          - id: q3v3_1_i
            type: u1
          - id: q3v3_2_i
            type: u1
          - id: com_i
            type: u1
          - id: ant_dep_i
            type: u1
          - id: q5v0_i
            type: u1
          - id: reset_raw_v_mon
            type: b1
          - id: lcl_com
            type: b1
          - id: lcl_5v0
            type: b1
          - id: dcdc_fab
            type: b1
          - id: lcl_depant
            type: b1
          - id: lcl_3v3_2
            type: b1
          - id: lcl_fab
            type: b1
          - id: dcdc_5v0
            type: b1
          - id: dcdc_3v3_2
            type: b1
          - id: lcl_compic
            type: b1
          - id: lcl_mainpic
            type: b1
          - id: hk_empty
            type: b5
          - id: mp_reset_counter
            type: u1
          - id: rssi
            type: u1
          - id: com_t
            type: u1
          - id: cmd_uplink_counter
            type: u1
          - id: mis_ack
            type: u1
          - id: aprs_flash
            type: u1
          - id: current_mis
            type: u1
          - id: mis_counter
            type: u1
          - id: mis_crc
            type: u1
          - id: gmsk_crc
            type: u2
            if: not _io.eof

      cam:
        seq:
          - id: image_data
            size: 64
          - id: gmsk_crc
            type: u2
            if: not _io.eof

########## NO change ##########

  aprs:
    seq:
      - id: ax25_frame
        type: ax25_frame
        doc-ref: 'https://www.tapr.org/pub_ax25.html'

    types:
      ax25_frame:
        seq:
          - id: ax25_header
            type: ax25_header
          - id: payload
            type:
              switch-on: ax25_header.ctl & 0x13
              cases:
                0x03: ui_frame
                0x13: ui_frame
                0x00: i_frame
                0x02: i_frame
                0x10: i_frame
                0x12: i_frame
                # 0x11: s_frame

      ax25_header:
        seq:
          - id: dest_callsign_raw
            type: callsign_raw
          - id: dest_ssid_raw
            type: ssid_mask
          - id: src_callsign_raw
            type: callsign_raw
          - id: src_ssid_raw
            type: ssid_mask
          - id: repeater
            type: repeater
            if: (src_ssid_raw.ssid_mask & 0x01) == 0
            doc: 'Repeater flag is set!'
          - id: ctl
            type: u1

      repeater:
        seq:
          - id: rpt_instance
            type: repeaters
            repeat: until
            repeat-until: ((_.rpt_ssid_raw.ssid_mask & 0x1) == 0x1)
            doc: 'Repeat until no repeater flag is set!'

      repeaters:
        seq:
          - id: rpt_callsign_raw
            type: callsign_raw
          - id: rpt_ssid_raw
            type: ssid_mask

      callsign_raw:
        seq:
          - id: callsign_ror
            process: ror(1)
            size: 6
            type: callsign

      callsign:
        seq:
          - id: callsign
            type: str
            encoding: ASCII
            size: 6

      ssid_mask:
        seq:
          - id: ssid_mask
            type: u1
        instances:
          ssid:
            value: (ssid_mask & 0x0f) >> 1
          hbit:
            value: (ssid_mask & 0x80) >> 7

      i_frame:
        seq:
          - id: pid
            type: u1
          - id: ax25_info
            type: ax25_info_data
            size-eos: true

      ui_frame:
        seq:
          - id: pid
            type: u1
          - id: ax25_info
            type: ax25_info_data
            size-eos: true

      ax25_info_data:
        seq:
          - id: data_monitor
            type: str
            encoding: utf-8
            size-eos: true
