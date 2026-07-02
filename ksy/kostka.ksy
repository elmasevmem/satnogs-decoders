---
meta:
  id: kostka
  title: KOSTKA slaninky decoder
  endian: be
doc:  |

  :field dest_callsign: ax25_frame.ax25_header.dest_callsign_raw.callsign_ror.callsign
  :field src_callsign: ax25_frame.ax25_header.src_callsign_raw.callsign_ror.callsign
  :field src_ssid: ax25_frame.ax25_header.src_ssid_raw.ssid
  :field dest_ssid: ax25_frame.ax25_header.dest_ssid_raw.ssid
  :field rpt_callsign: ax25_frame.ax25_header.repeater.rpt_instance[0].rpt_callsign_raw.callsign_ror.callsign
  :field ctl: ax25_frame.ax25_header.ctl
  :field pid: ax25_frame.data.pid
  :field monitor: ax25_frame.data.ax25_info.monitor
  :field packet_type_q: ax25_frame.data.ax25_info.packet_type_q
  :field item_count: ax25_frame.data.ax25_info.item_count
  :field message: ax25_frame.data.ax25_info.body.message

  :field obc_sys_stat: ax25_frame.data.ax25_info.body.obc_sys_stat
  :field obc_sat_opmode: ax25_frame.data.ax25_info.body.obc_sat_opmode
  :field obc_cpu_load_perc: ax25_frame.data.ax25_info.body.obc_cpu_load_perc
  :field obc_uptime: ax25_frame.data.ax25_info.body.obc_uptime
  :field obc_uptime_tot: ax25_frame.data.ax25_info.body.obc_uptime_tot
  :field obc_unix_time: ax25_frame.data.ax25_info.body.obc_unix_time
  :field obc_last_err: ax25_frame.data.ax25_info.body.obc_last_err
  :field obc_temp_mcu_f: ax25_frame.data.ax25_info.body.obc_temp_mcu_f
  :field obc_temp_ext_f: ax25_frame.data.ax25_info.body.obc_temp_ext_f

  :field mrg_uptime: ax25_frame.data.ax25_info.body.mrg_uptime
  :field mrg_uptime_tot: ax25_frame.data.ax25_info.body.mrg_uptime_tot
  :field mrg_reset_cnt: ax25_frame.data.ax25_info.body.mrg_reset_cnt
  :field mrg_rf_reset_cnt: ax25_frame.data.ax25_info.body.mrg_rf_reset_cnt
  :field mrg_temp_mcu: ax25_frame.data.ax25_info.body.mrg_temp_mcu
  :field mrg_temp_rf: ax25_frame.data.ax25_info.body.mrg_temp_rf
  :field mrg_temp_pa: ax25_frame.data.ax25_info.body.mrg_temp_pa
  :field mrg_digipeater_cnt: ax25_frame.data.ax25_info.body.mrg_digipeater_cnt
  :field mrg_last_digipeater: ax25_frame.data.ax25_info.body.mrg_last_digipeater
  :field mrg_rx_packet_cnt: ax25_frame.data.ax25_info.body.mrg_rx_packet_cnt
  :field mrg_tx_packet_cnt: ax25_frame.data.ax25_info.body.mrg_tx_packet_cnt
  :field mrg_act_rssi_raw: ax25_frame.data.ax25_info.body.mrg_act_rssi_raw
  :field mrg_dcd_rssi_raw: ax25_frame.data.ax25_info.body.mrg_dcd_rssi_raw

  :field sol_temp_xp_f: ax25_frame.data.ax25_info.body.sol_temp_xp_f
  :field sol_temp_xn_f: ax25_frame.data.ax25_info.body.sol_temp_xn_f
  :field sol_temp_yp_f: ax25_frame.data.ax25_info.body.sol_temp_yp_f
  :field sol_temp_yn_f: ax25_frame.data.ax25_info.body.sol_temp_yn_f
  :field sol_temp_zp_f: ax25_frame.data.ax25_info.body.sol_temp_zp_f
  :field sol_volt_xp_f: ax25_frame.data.ax25_info.body.sol_volt_xp_f
  :field sol_volt_xn_f: ax25_frame.data.ax25_info.body.sol_volt_xn_f
  :field sol_volt_yp_f: ax25_frame.data.ax25_info.body.sol_volt_yp_f
  :field sol_volt_yn_f: ax25_frame.data.ax25_info.body.sol_volt_yn_f
  :field sol_volt_zp_f: ax25_frame.data.ax25_info.body.sol_volt_zp_f

  :field eps_uptime: ax25_frame.data.ax25_info.body.eps_uptime
  :field eps_uptime_tot: ax25_frame.data.ax25_info.body.eps_uptime_tot
  :field eps_reset_cnt: ax25_frame.data.ax25_info.body.eps_reset_cnt
  :field eps_temp_board: ax25_frame.data.ax25_info.body.eps_temp_board
  :field eps_temp_bat: ax25_frame.data.ax25_info.body.eps_temp_bat
  :field eps_bat_charge: ax25_frame.data.ax25_info.body.eps_bat_charge
  :field eps_bat_in: ax25_frame.data.ax25_info.body.eps_bat_in
  :field eps_bat_out: ax25_frame.data.ax25_info.body.eps_bat_out
  :field eps_unreg: ax25_frame.data.ax25_info.body.eps_unreg
  :field eps_ch1: ax25_frame.data.ax25_info.body.eps_ch1
  :field eps_ch2: ax25_frame.data.ax25_info.body.eps_ch2
  :field eps_ch3: ax25_frame.data.ax25_info.body.eps_ch3
  :field eps_ch4: ax25_frame.data.ax25_info.body.eps_ch4
  :field eps_ch5: ax25_frame.data.ax25_info.body.eps_ch5
  :field eps_ch6: ax25_frame.data.ax25_info.body.eps_ch6

#-------------------------------------------------------------

seq:
  - id: ax25_frame
    type: ax25_frame
    doc-ref: "https://www.tapr.org/pub_ax25.html"

types:
  ax25_frame:
    seq:
      - id: ax25_header
        type: ax25_header
      - id: data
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
        doc: "Repeater flag is set!"
      - id: ctl
        type: u1

  repeater:
    seq:
      - id: rpt_instance
        type: repeaters
        repeat: until
        repeat-until: ((_.rpt_ssid_raw.ssid_mask & 0x1) == 0x1)
        doc: "Repeat until no repeater flag is set!"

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
        valid:
          any-of: ['"CQ    "','"OK0KST"']
  ssid_mask:
    seq:
      - id: ssid_mask
        type: u1
    instances:
      ssid:
        value: (ssid_mask & 0x0f) >> 1
  i_frame:
    seq:
      - id: pid
        type: u1
      - id: ax25_info
        type: tlm
        size-eos: true
  ui_frame:
    seq:
      - id: pid
        type: u1
      - id: ax25_info
        type: tlm
        size-eos: true

 #----------------------------------------------------------

  tlm:
    instances:
      item_counter:
        pos: 0
        type: item_counter_t

      body:
        pos: 0
        type:
          switch-on: item_counter.fields.size
          cases:
            9: obc
            14: mrg
            10: sol
            15: eps

# ---------------------------------------------------------

  item_counter_t:
    seq:
      - id: fields
        type: item_field
        repeat: eos

  item_field:
    seq:
      - id: value
        type: str
        terminator: 0x2C
        eos-error: false
        encoding: ascii

  obc:
    seq:
      - id: obc_sys_stat_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "obc_sys_stat"
      - id: obc_sat_opmode_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "obc_sat_opmode"
      - id: obc_cpu_load_perc_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "obc_cpu_load_perc"
      - id: obc_uptime_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "obc_uptime"
      - id: obc_uptime_tot_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "obc_uptime_tot"
      - id: obc_unix_time_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "obc_unix_time"
      - id: obc_last_err_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "obc_last_err"
      - id: obc_temp_mcu_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "obc_temp_mcu integer part"
      - id: obc_temp_mcu_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "obc_temp_mcu fractional part"
      - id: obc_temp_ext_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "obc_temp_ext integer part"
      - id: obc_temp_ext_frac_str
        type: str
        size-eos: true
        encoding: ASCII
        doc: "obc_temp_ext fractional part"

    instances:
      obc_sys_stat:
        value: obc_sys_stat_str.to_i
      obc_sat_opmode:
        value: obc_sat_opmode_str.to_i
      obc_cpu_load_perc:
        value: obc_cpu_load_perc_str.to_i
      obc_uptime:
        value: obc_uptime_str.to_i
      obc_uptime_tot:
        value: obc_uptime_tot_str.to_i
      obc_unix_time:
        value: obc_unix_time_str.to_i
      obc_last_err:
        value: obc_last_err_str.to_i
      obc_temp_mcu_f:
        value: 'obc_temp_mcu_int_str.to_i >= 0 ? (obc_temp_mcu_int_str.to_i + obc_temp_mcu_frac_str.to_i / 100.0) : (obc_temp_mcu_int_str.to_i - obc_temp_mcu_frac_str.to_i / 100.0)'
      obc_temp_ext_f:
        value: 'obc_temp_ext_int_str.to_i >= 0 ? (obc_temp_ext_int_str.to_i + obc_temp_ext_frac_str.to_i / 100.0) : (obc_temp_ext_int_str.to_i - obc_temp_ext_frac_str.to_i / 100.0)'

  mrg:
    seq:
      - id: mrg_packet_id_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_packet_id_str"
      - id: mrg_uptime_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_uptime"
      - id: mrg_uptime_tot_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_uptime_tot"
      - id: mrg_reset_cnt_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_reset_cnt"
      - id: mrg_rf_reset_cnt_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_rf_reset_cnt"
      - id: mrg_temp_mcu_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_temp_mcu"
      - id: mrg_temp_rf_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_temp_rf"
      - id: mrg_temp_pa_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_temp_pa"
      - id: mrg_digipeater_cnt_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_digipeater_cnt"
      - id: mrg_last_digipeater_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_last_digipeater"
      - id: mrg_rx_packet_cnt_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_rx_packet_cnt"
      - id: mrg_tx_packet_cnt_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_tx_packet_cnt"
      - id: mrg_act_rssi_raw_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "mrg_act_rssi_raw"
      - id: mrg_dcd_rssi_raw_str
        type: str
        terminator: 0x00
        encoding: UTF-8
        doc: "mrg_dcd_rssi_raw"

    instances:
      mrg_uptime:
        value: mrg_uptime_str.to_i
      mrg_uptime_tot:
        value: mrg_uptime_tot_str.to_i
      mrg_reset_cnt:
        value: mrg_reset_cnt_str.to_i
      mrg_rf_reset_cnt:
        value: mrg_rf_reset_cnt_str.to_i
      mrg_temp_mcu:
        value: mrg_temp_mcu_str.to_i
      mrg_temp_rf:
        value: mrg_temp_rf_str.to_i
      mrg_temp_pa:
        value: mrg_temp_pa_str.to_i
      mrg_digipeater_cnt:
        value: mrg_digipeater_cnt_str.to_i
      mrg_last_digipeater:
        value: mrg_last_digipeater_str
      mrg_rx_packet_cnt:
        value: mrg_rx_packet_cnt_str.to_i
      mrg_tx_packet_cnt:
        value: mrg_tx_packet_cnt_str.to_i
      mrg_act_rssi_raw:
        value: ((mrg_act_rssi_raw_str.to_i /2) - 134)
      mrg_dcd_rssi_raw:
        value: ((mrg_dcd_rssi_raw_str.to_i /2) - 134)

  sol:
    seq:
      - id: sol_temp_xp_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_temp_xp integer part"
      - id: sol_temp_xp_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_temp_xp fractional part"
      - id: sol_temp_xn_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_temp_xn integer part"
      - id: sol_temp_xn_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_temp_xn fractional part"
      - id: sol_temp_yp_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_temp_yp integer part"
      - id: sol_temp_yp_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_temp_yp fractional part"
      - id: sol_temp_yn_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_temp_yn integer part"
      - id: sol_temp_yn_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_temp_yn fractional part"
      - id: sol_temp_zp_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_temp_zp integer part"
      - id: sol_temp_zp_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_temp_zp fractional part"
      - id: sol_volt_xp_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_volt_xp integer part"
      - id: sol_volt_xp_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_volt_xp fractional part"
      - id: sol_volt_xn_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_volt_xn integer part"
      - id: sol_volt_xn_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_volt_xn fractional part"
      - id: sol_volt_yp_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_volt_yp integer part"
      - id: sol_volt_yp_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_volt_yp fractional part"
      - id: sol_volt_yn_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_volt_yn integer part"
      - id: sol_volt_yn_frac_str
        type: str
        terminator: 0x2C
        encoding: ASCII
        doc: "sol_volt_yn fractional part"
      - id: sol_volt_zp_int_str
        type: str
        terminator: 0x2E
        encoding: ASCII
        doc: "sol_volt_zp integer part"
      - id: sol_volt_zp_frac_str
        type: str
        size-eos: true
        encoding: ASCII
        doc: "sol_volt_zp fractional part"

    instances:
      sol_temp_xp_f:
        value: 'sol_temp_xp_int_str.to_i >= 0 ? (sol_temp_xp_int_str.to_i + sol_temp_xp_frac_str.to_i / 100.0) : (sol_temp_xp_int_str.to_i - sol_temp_xp_frac_str.to_i / 100.0)'
      sol_temp_xn_f:
        value: 'sol_temp_xn_int_str.to_i >= 0 ? (sol_temp_xn_int_str.to_i + sol_temp_xn_frac_str.to_i / 100.0) : (sol_temp_xn_int_str.to_i - sol_temp_xn_frac_str.to_i / 100.0)'
      sol_temp_yp_f:
        value: 'sol_temp_yp_int_str.to_i >= 0 ? (sol_temp_yp_int_str.to_i + sol_temp_yp_frac_str.to_i / 100.0) : (sol_temp_yp_int_str.to_i - sol_temp_yp_frac_str.to_i / 100.0)'
      sol_temp_yn_f:
        value: 'sol_temp_yn_int_str.to_i >= 0 ? (sol_temp_yn_int_str.to_i + sol_temp_yn_frac_str.to_i / 100.0) : (sol_temp_yn_int_str.to_i - sol_temp_yn_frac_str.to_i / 100.0)'
      sol_temp_zp_f:
        value: 'sol_temp_zp_int_str.to_i >= 0 ? (sol_temp_zp_int_str.to_i + sol_temp_zp_frac_str.to_i / 100.0) : (sol_temp_zp_int_str.to_i - sol_temp_zp_frac_str.to_i / 100.0)'
      sol_volt_xp_f:
        value: 'sol_volt_xp_int_str.to_i >= 0 ? (sol_volt_xp_int_str.to_i + sol_volt_xp_frac_str.to_i / 100.0) : (sol_volt_xp_int_str.to_i - sol_volt_xp_frac_str.to_i / 100.0)'
      sol_volt_xn_f:
        value: 'sol_volt_xn_int_str.to_i >= 0 ? (sol_volt_xn_int_str.to_i + sol_volt_xn_frac_str.to_i / 100.0) : (sol_volt_xn_int_str.to_i - sol_volt_xn_frac_str.to_i / 100.0)'
      sol_volt_yp_f:
        value: 'sol_volt_yp_int_str.to_i >= 0 ? (sol_volt_yp_int_str.to_i + sol_volt_yp_frac_str.to_i / 100.0) : (sol_volt_yp_int_str.to_i - sol_volt_yp_frac_str.to_i / 100.0)'
      sol_volt_yn_f:
        value: 'sol_volt_yn_int_str.to_i >= 0 ? (sol_volt_yn_int_str.to_i + sol_volt_yn_frac_str.to_i / 100.0) : (sol_volt_yn_int_str.to_i - sol_volt_yn_frac_str.to_i / 100.0)'
      sol_volt_zp_f:
        value: 'sol_volt_zp_int_str.to_i >= 0 ? (sol_volt_zp_int_str.to_i + sol_volt_zp_frac_str.to_i / 100.0) : (sol_volt_zp_int_str.to_i - sol_volt_zp_frac_str.to_i / 100.0)'


  eps:
    seq:
      - id: eps_uptime_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_uptime"
      - id: eps_uptime_tot_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_uptime_tot"
      - id: eps_reset_cnt_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_reset_cnt"
      - id: eps_temp_board_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_temp_board"
      - id: eps_temp_bat_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_temp_bat"
      - id: eps_bat_charge_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_bat_charge"
      - id: eps_bat_in_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_bat_in"
      - id: eps_bat_out_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_bat_out"
      - id: eps_unreg_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_unreg"
      - id: eps_ch1_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_ch1"
      - id: eps_ch2_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_ch2"
      - id: eps_ch3_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_ch3"
      - id: eps_ch4_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_ch4"
      - id: eps_ch5_str
        type: str
        terminator: 0x2C
        encoding: UTF-8
        doc: "eps_ch5"
      - id: eps_ch6_str
        type: str
        size-eos: true
        encoding: UTF-8
        doc: "eps_ch6"

    instances:
      eps_uptime:
        value: eps_uptime_str.to_i
      eps_uptime_tot:
        value: eps_uptime_tot_str.to_i
      eps_reset_cnt:
        value: eps_reset_cnt_str.to_i
      eps_temp_board:
        value: eps_temp_board_str.to_i
      eps_temp_bat:
        value: eps_temp_bat_str.to_i
      eps_bat_charge:
        value: eps_bat_charge_str.to_i
      eps_bat_in:
        value: eps_bat_in_str.to_i
      eps_bat_out:
        value: eps_bat_out_str.to_i
      eps_unreg:
        value: eps_unreg_str.to_i
      eps_ch1:
        value: eps_ch1_str.to_i
      eps_ch2:
        value: eps_ch2_str.to_i
      eps_ch3:
        value: eps_ch3_str.to_i
      eps_ch4:
        value: eps_ch4_str.to_i
      eps_ch5:
        value: eps_ch5_str.to_i
      eps_ch6:
        value: eps_ch6_str.to_i
