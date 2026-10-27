---
meta:
  id: origamisat2
  endian: be
doc-ref: |
  'ORI-2-0027-OPR OrigamiSat-2 FM downlink communication data format (ver. 2026-04-21), Institute of Science Tokyo'
  'http://www.origami.titech.ac.jp/wp/wp-content/uploads/2026/04/b4253adc6685d242f224d5608913004c.pdf'
doc: |
  :field dest_callsign: ax25_frame.ax25_header.dest_callsign_raw.callsign_ror.callsign
  :field src_callsign: ax25_frame.ax25_header.src_callsign_raw.callsign_ror.callsign
  :field src_ssid: ax25_frame.ax25_header.src_ssid_raw.ssid
  :field dest_ssid: ax25_frame.ax25_header.dest_ssid_raw.ssid
  :field rpt_callsign: ax25_frame.ax25_header.repeater.rpt_instance[0].rpt_callsign_raw.callsign_ror.callsign
  :field ctl: ax25_frame.ax25_header.ctl
  :field pid: ax25_frame.payload.pid
  :field packet_length: ax25_frame.payload.ax25_info.header.packet_length
  :field gen_timing: ax25_frame.payload.ax25_info.header.gen_timing
  :field telemetry_id: ax25_frame.payload.ax25_info.header.telemetry_id
  :field telemetry_count: ax25_frame.payload.ax25_info.header.telemetry_count
  :field onboard_unix_time: ax25_frame.payload.ax25_info.header.onboard_unix_time
  :field cmd_id: ax25_frame.payload.ax25_info.header.cmd_id
  :field cmd_status: ax25_frame.payload.ax25_info.header.cmd_status
  :field cmd_error: ax25_frame.payload.ax25_info.header.cmd_error
  :field cmd_recv_count: ax25_frame.payload.ax25_info.header.cmd_recv_count
  :field last_cmd_dest: ax25_frame.payload.ax25_info.body.last_cmd_dest
  :field telemetry_kind: ax25_frame.payload.ax25_info.body.telemetry_kind
  :field mode_transition: ax25_frame.payload.ax25_info.body.mode_transition
  :field mobc_mode: ax25_frame.payload.ax25_info.body.mobc_mode
  :field master_cycle: ax25_frame.payload.ax25_info.body.master_cycle
  :field mobc_reboot_count: ax25_frame.payload.ax25_info.body.mobc_reboot_count
  :field rx_mcu_reboot_count: ax25_frame.payload.ax25_info.body.rx_mcu_reboot_count
  :field pending_cmd_count: ax25_frame.payload.ax25_info.body.pending_cmd_count
  :field pwr_ctx: ax25_frame.payload.ax25_info.body.pwr_ctx
  :field pwr_mast: ax25_frame.payload.ax25_info.body.pwr_mast
  :field pwr_adcs: ax25_frame.payload.ax25_info.body.pwr_adcs
  :field pwr_raspi: ax25_frame.payload.ax25_info.body.pwr_raspi
  :field pwr_fuse: ax25_frame.payload.ax25_info.body.pwr_fuse
  :field pwr_ch_c: ax25_frame.payload.ax25_info.body.pwr_ch_c
  :field pwr_ch_e: ax25_frame.payload.ax25_info.body.pwr_ch_e
  :field pwr_rx: ax25_frame.payload.ax25_info.body.pwr_rx
  :field pwr_bus_tx: ax25_frame.payload.ax25_info.body.pwr_bus_tx
  :field pwr_bus_if: ax25_frame.payload.ax25_info.body.pwr_bus_if
  :field pwr_imu: ax25_frame.payload.ax25_info.body.pwr_imu
  :field battery_voltage: ax25_frame.payload.ax25_info.body.battery_voltage
  :field battery_current: ax25_frame.payload.ax25_info.body.battery_current
  :field sap_current_y_pm: ax25_frame.payload.ax25_info.body.sap_current_y_pm
  :field sap_current_x_m: ax25_frame.payload.ax25_info.body.sap_current_x_m
  :field sap_current_z_p: ax25_frame.payload.ax25_info.body.sap_current_z_p
  :field sap_current_z_m: ax25_frame.payload.ax25_info.body.sap_current_z_m
  :field sap_current_tfsc: ax25_frame.payload.ax25_info.body.sap_current_tfsc
  :field sap_voltage_y_x: ax25_frame.payload.ax25_info.body.sap_voltage_y_x
  :field sap_voltage_z_pm: ax25_frame.payload.ax25_info.body.sap_voltage_z_pm
  :field sap_voltage_tfsc: ax25_frame.payload.ax25_info.body.sap_voltage_tfsc
  :field tfsc_mission_current: ax25_frame.payload.ax25_info.body.tfsc_mission_current
  :field tfsc_mission_voltage: ax25_frame.payload.ax25_info.body.tfsc_mission_voltage
  :field ctx_current: ax25_frame.payload.ax25_info.body.ctx_current
  :field ctx_voltage: ax25_frame.payload.ax25_info.body.ctx_voltage
  :field mast_current: ax25_frame.payload.ax25_info.body.mast_current
  :field mast_voltage: ax25_frame.payload.ax25_info.body.mast_voltage
  :field adcs_current: ax25_frame.payload.ax25_info.body.adcs_current
  :field adcs_voltage: ax25_frame.payload.ax25_info.body.adcs_voltage
  :field msn_current: ax25_frame.payload.ax25_info.body.msn_current
  :field msn_voltage: ax25_frame.payload.ax25_info.body.msn_voltage
  :field fuse_current: ax25_frame.payload.ax25_info.body.fuse_current
  :field fuse_voltage: ax25_frame.payload.ax25_info.body.fuse_voltage
  :field ch_c_current: ax25_frame.payload.ax25_info.body.ch_c_current
  :field ch_c_voltage: ax25_frame.payload.ax25_info.body.ch_c_voltage
  :field bus_current: ax25_frame.payload.ax25_info.body.bus_current
  :field bus_voltage: ax25_frame.payload.ax25_info.body.bus_voltage
  :field unreg_line_current: ax25_frame.payload.ax25_info.body.unreg_line_current
  :field dcdc5v_line_current: ax25_frame.payload.ax25_info.body.dcdc5v_line_current
  :field uvc_enabled: ax25_frame.payload.ax25_info.body.uvc_enabled
  :field uvc_level: ax25_frame.payload.ax25_info.body.uvc_level
  :field uvc_threshold_1: ax25_frame.payload.ax25_info.body.uvc_threshold_1
  :field uvc_threshold_2: ax25_frame.payload.ax25_info.body.uvc_threshold_2
  :field uvc_threshold_3: ax25_frame.payload.ax25_info.body.uvc_threshold_3
  :field uvc_threshold_4: ax25_frame.payload.ax25_info.body.uvc_threshold_4
  :field pdu_system: ax25_frame.payload.ax25_info.body.pdu_system
  :field temp_structure_ym: ax25_frame.payload.ax25_info.body.temp_structure_ym
  :field temp_tfsc1: ax25_frame.payload.ax25_info.body.temp_tfsc1
  :field temp_tfsc2: ax25_frame.payload.ax25_info.body.temp_tfsc2
  :field temp_battery: ax25_frame.payload.ax25_info.body.temp_battery
  :field temp_adcs: ax25_frame.payload.ax25_info.body.temp_adcs
  :field temp_ctx: ax25_frame.payload.ax25_info.body.temp_ctx
  :field temp_raspi: ax25_frame.payload.ax25_info.body.temp_raspi
  :field temp_msn: ax25_frame.payload.ax25_info.body.temp_msn
  :field temp_mast_motor: ax25_frame.payload.ax25_info.body.temp_mast_motor
  :field temp_uhf_tx: ax25_frame.payload.ax25_info.body.temp_uhf_tx
  :field temp_mobc1: ax25_frame.payload.ax25_info.body.temp_mobc1
  :field temp_mobc2: ax25_frame.payload.ax25_info.body.temp_mobc2
  :field temp_mobc_imu: ax25_frame.payload.ax25_info.body.temp_mobc_imu
  :field gyro_x: ax25_frame.payload.ax25_info.body.gyro_x
  :field gyro_y: ax25_frame.payload.ax25_info.body.gyro_y
  :field gyro_z: ax25_frame.payload.ax25_info.body.gyro_z
  :field latitude_deg: ax25_frame.payload.ax25_info.body.latitude_deg
  :field orbit_calc_enabled: ax25_frame.payload.ax25_info.body.orbit_calc_enabled
  :field rssi: ax25_frame.payload.ax25_info.body.rssi
  :field ctx_tlm_count: ax25_frame.payload.ax25_info.body.ctx_tlm_count
  :field ctx_op_mode: ax25_frame.payload.ax25_info.body.ctx_op_mode.b64encstring.data_b64_encoded
  :field ctx_tx_power: ax25_frame.payload.ax25_info.body.ctx_tx_power
  :field ctx_tx_mode: ax25_frame.payload.ax25_info.body.ctx_tx_mode.b64encstring.data_b64_encoded
  :field ctx_tlm_enabled: ax25_frame.payload.ax25_info.body.ctx_tlm_enabled
  :field mast_encoder: ax25_frame.payload.ax25_info.body.mast_encoder
  :field fram_block_cmd_id: ax25_frame.payload.ax25_info.body.fram_block_cmd_id
  :field fram_block_cmd_pos: ax25_frame.payload.ax25_info.body.fram_block_cmd_pos
  :field hk_dr_sector: ax25_frame.payload.ax25_info.body.hk_dr_sector
  :field hk_dr_packet: ax25_frame.payload.ax25_info.body.hk_dr_packet
  :field msn_dr_sector: ax25_frame.payload.ax25_info.body.msn_dr_sector
  :field msn_dr_packet: ax25_frame.payload.ax25_info.body.msn_dr_packet
  :field dr_delete_enabled: ax25_frame.payload.ax25_info.body.dr_delete_enabled
  :field dr_timetag_enabled: ax25_frame.payload.ax25_info.body.dr_timetag_enabled
  :field tlm_interval_s: ax25_frame.payload.ax25_info.body.tlm_interval_s
  :field raspi_ic_temp_c: ax25_frame.payload.ax25_info.body.raspi_ic_temp_c
  :field throttle_status: ax25_frame.payload.ax25_info.body.throttle_status
  :field sd_img_count: ax25_frame.payload.ax25_info.body.sd_img_count
  :field sd_video_count: ax25_frame.payload.ax25_info.body.sd_video_count
  :field sd_total_count: ax25_frame.payload.ax25_info.body.sd_total_count
  :field sd_free_mb: ax25_frame.payload.ax25_info.body.sd_free_mb
  :field sd_free_kb: ax25_frame.payload.ax25_info.body.sd_free_kb
  :field sd_total_size_mb: ax25_frame.payload.ax25_info.body.sd_total_size_mb
  :field sd_total_size_kb: ax25_frame.payload.ax25_info.body.sd_total_size_kb
  :field raspi_reboot_count: ax25_frame.payload.ax25_info.body.raspi_reboot_count
  :field adcs_mode: ax25_frame.payload.ax25_info.body.adcs_mode
  :field adcs_mode_trans: ax25_frame.payload.ax25_info.body.adcs_mode_trans
  :field adcs_reboot_count: ax25_frame.payload.ax25_info.body.adcs_reboot_count
  :field att_prop_time: ax25_frame.payload.ax25_info.body.att_prop_time
  :field quat_x: ax25_frame.payload.ax25_info.body.quat_x
  :field quat_y: ax25_frame.payload.ax25_info.body.quat_y
  :field quat_z: ax25_frame.payload.ax25_info.body.quat_z
  :field quat_w: ax25_frame.payload.ax25_info.body.quat_w
  :field prev_adcs_mode: ax25_frame.payload.ax25_info.body.prev_adcs_mode
  :field tdsp_id: ax25_frame.payload.ax25_info.body.tdsp_id
  :field sunsensor_power: ax25_frame.payload.ax25_info.body.sunsensor_power
  :field sens1_power: ax25_frame.payload.ax25_info.body.sens1_power
  :field sens2_power: ax25_frame.payload.ax25_info.body.sens2_power
  :field mtq_power: ax25_frame.payload.ax25_info.body.mtq_power
  :field adcs_time_jd: ax25_frame.payload.ax25_info.body.adcs_time_jd
  :field sens_current_ma: ax25_frame.payload.ax25_info.body.sens_current_ma
  :field sens_voltage_v: ax25_frame.payload.ax25_info.body.sens_voltage_v
  :field mtq_current_ma: ax25_frame.payload.ax25_info.body.mtq_current_ma
  :field mtq_voltage_v: ax25_frame.payload.ax25_info.body.mtq_voltage_v
  :field sens1_temp_c: ax25_frame.payload.ax25_info.body.sens1_temp_c
  :field sens2_temp_c: ax25_frame.payload.ax25_info.body.sens2_temp_c
  :field sunsensor_illum_x: ax25_frame.payload.ax25_info.body.sunsensor_illum_x
  :field sunsensor_illum_y: ax25_frame.payload.ax25_info.body.sunsensor_illum_y
  :field sunsensor_illum_z: ax25_frame.payload.ax25_info.body.sunsensor_illum_z
  :field valid_mag_sensor: ax25_frame.payload.ax25_info.body.valid_mag_sensor
  :field valid_gyro_sensor: ax25_frame.payload.ax25_info.body.valid_gyro_sensor
  :field sunsensor_x_alpha: ax25_frame.payload.ax25_info.body.sunsensor_x_alpha
  :field sunsensor_x_beta: ax25_frame.payload.ax25_info.body.sunsensor_x_beta
  :field sunsensor_y_alpha: ax25_frame.payload.ax25_info.body.sunsensor_y_alpha
  :field sunsensor_y_beta: ax25_frame.payload.ax25_info.body.sunsensor_y_beta
  :field sunsensor_z_alpha: ax25_frame.payload.ax25_info.body.sunsensor_z_alpha
  :field sunsensor_z_beta: ax25_frame.payload.ax25_info.body.sunsensor_z_beta
  :field gyro_x_est: ax25_frame.payload.ax25_info.body.gyro_x_est
  :field gyro_y_est: ax25_frame.payload.ax25_info.body.gyro_y_est
  :field gyro_z_est: ax25_frame.payload.ax25_info.body.gyro_z_est
  :field gyro_x_obs: ax25_frame.payload.ax25_info.body.gyro_x_obs
  :field gyro_y_obs: ax25_frame.payload.ax25_info.body.gyro_y_obs
  :field gyro_z_obs: ax25_frame.payload.ax25_info.body.gyro_z_obs
  :field mag_x_est: ax25_frame.payload.ax25_info.body.mag_x_est
  :field mag_y_est: ax25_frame.payload.ax25_info.body.mag_y_est
  :field mag_z_est: ax25_frame.payload.ax25_info.body.mag_z_est
  :field mag_x_obs: ax25_frame.payload.ax25_info.body.mag_x_obs
  :field mag_y_obs: ax25_frame.payload.ax25_info.body.mag_y_obs
  :field mag_z_obs: ax25_frame.payload.ax25_info.body.mag_z_obs
  :field sun_dir_x: ax25_frame.payload.ax25_info.body.sun_dir_x
  :field sun_dir_y: ax25_frame.payload.ax25_info.body.sun_dir_y
  :field sun_dir_z: ax25_frame.payload.ax25_info.body.sun_dir_z
  :field pos_x: ax25_frame.payload.ax25_info.body.pos_x
  :field pos_y: ax25_frame.payload.ax25_info.body.pos_y
  :field pos_z: ax25_frame.payload.ax25_info.body.pos_z
  :field vel_x: ax25_frame.payload.ax25_info.body.vel_x
  :field vel_y: ax25_frame.payload.ax25_info.body.vel_y
  :field vel_z: ax25_frame.payload.ax25_info.body.vel_z
  :field rmm_x: ax25_frame.payload.ax25_info.body.rmm_x
  :field rmm_y: ax25_frame.payload.ax25_info.body.rmm_y
  :field rmm_z: ax25_frame.payload.ax25_info.body.rmm_z
  :field now_throttled: ax25_frame.payload.ax25_info.body.now_throttled
  :field now_undervoltage: ax25_frame.payload.ax25_info.body.now_undervoltage
  :field now_freq_capped: ax25_frame.payload.ax25_info.body.now_freq_capped
  :field now_temp_limited: ax25_frame.payload.ax25_info.body.now_temp_limited
  :field hist_throttled: ax25_frame.payload.ax25_info.body.hist_throttled
  :field hist_undervoltage: ax25_frame.payload.ax25_info.body.hist_undervoltage
  :field hist_freq_capped: ax25_frame.payload.ax25_info.body.hist_freq_capped
  :field hist_temp_limited: ax25_frame.payload.ax25_info.body.hist_temp_limited
  :field cmd_time_1: ax25_frame.payload.ax25_info.body.cmd_times[0]
  :field cmd_time_2: ax25_frame.payload.ax25_info.body.cmd_times[1]
  :field cmd_time_3: ax25_frame.payload.ax25_info.body.cmd_times[2]
  :field cmd_time_4: ax25_frame.payload.ax25_info.body.cmd_times[3]
  :field cmd_time_5: ax25_frame.payload.ax25_info.body.cmd_times[4]
  :field cmd_time_6: ax25_frame.payload.ax25_info.body.cmd_times[5]
  :field cmd_time_7: ax25_frame.payload.ax25_info.body.cmd_times[6]
  :field cmd_time_8: ax25_frame.payload.ax25_info.body.cmd_times[7]
  :field cmd_time_9: ax25_frame.payload.ax25_info.body.cmd_times[8]
  :field cmd_time_10: ax25_frame.payload.ax25_info.body.cmd_times[9]
  :field cmd_time_11: ax25_frame.payload.ax25_info.body.cmd_times[10]
  :field cmd_time_12: ax25_frame.payload.ax25_info.body.cmd_times[11]
  :field cmd_time_13: ax25_frame.payload.ax25_info.body.cmd_times[12]
  :field cmd_time_14: ax25_frame.payload.ax25_info.body.cmd_times[13]
  :field cmd_time_15: ax25_frame.payload.ax25_info.body.cmd_times[14]
  :field cmd_time_16: ax25_frame.payload.ax25_info.body.cmd_times[15]
  :field cmd_time_17: ax25_frame.payload.ax25_info.body.cmd_times[16]
  :field cmd_time_18: ax25_frame.payload.ax25_info.body.cmd_times[17]
  :field cmd_time_19: ax25_frame.payload.ax25_info.body.cmd_times[18]
  :field cmd_time_20: ax25_frame.payload.ax25_info.body.cmd_times[19]
  :field cmd_time_21: ax25_frame.payload.ax25_info.body.cmd_times[20]
  :field cmd_time_22: ax25_frame.payload.ax25_info.body.cmd_times[21]
  :field cmd_time_23: ax25_frame.payload.ax25_info.body.cmd_times[22]
  :field cmd_time_24: ax25_frame.payload.ax25_info.body.cmd_times[23]
  :field cmd_time_25: ax25_frame.payload.ax25_info.body.cmd_times[24]
  :field cmd_time_26: ax25_frame.payload.ax25_info.body.cmd_times[25]
  :field cmd_time_27: ax25_frame.payload.ax25_info.body.cmd_times[26]
  :field cmd_time_28: ax25_frame.payload.ax25_info.body.cmd_times[27]
  :field cmd_time_29: ax25_frame.payload.ax25_info.body.cmd_times[28]
  :field cmd_time_30: ax25_frame.payload.ax25_info.body.cmd_times[29]
  :field cmd_time_31: ax25_frame.payload.ax25_info.body.cmd_times[30]
  :field cmd_time_32: ax25_frame.payload.ax25_info.body.cmd_times[31]
  :field cmd_time_33: ax25_frame.payload.ax25_info.body.cmd_times[32]
  :field cmd_time_34: ax25_frame.payload.ax25_info.body.cmd_times[33]
  :field cmd_time_35: ax25_frame.payload.ax25_info.body.cmd_times[34]
  :field cmd_time_36: ax25_frame.payload.ax25_info.body.cmd_times[35]
  :field cmd_time_37: ax25_frame.payload.ax25_info.body.cmd_times[36]
  :field cmd_time_38: ax25_frame.payload.ax25_info.body.cmd_times[37]
  :field cmd_time_39: ax25_frame.payload.ax25_info.body.cmd_times[38]
  :field cmd_time_40: ax25_frame.payload.ax25_info.body.cmd_times[39]
  :field cmd_time_41: ax25_frame.payload.ax25_info.body.cmd_times[40]
  :field cmd_time_42: ax25_frame.payload.ax25_info.body.cmd_times[41]
  :field cmd_time_43: ax25_frame.payload.ax25_info.body.cmd_times[42]
  :field cmd_time_44: ax25_frame.payload.ax25_info.body.cmd_times[43]
  :field cmd_time_45: ax25_frame.payload.ax25_info.body.cmd_times[44]
  :field cmd_time_46: ax25_frame.payload.ax25_info.body.cmd_times[45]
  :field cmd_time_47: ax25_frame.payload.ax25_info.body.cmd_times[46]
  :field cmd_time_48: ax25_frame.payload.ax25_info.body.cmd_times[47]
  :field block_id: ax25_frame.payload.ax25_info.body.block_id
  :field block_enabled: ax25_frame.payload.ax25_info.body.block_enabled
  :field cmd1_dest: ax25_frame.payload.ax25_info.body.commands[0].dest
  :field cmd1_id: ax25_frame.payload.ax25_info.body.commands[0].id
  :field cmd1_rel_time: ax25_frame.payload.ax25_info.body.commands[0].rel_time
  :field cmd2_dest: ax25_frame.payload.ax25_info.body.commands[1].dest
  :field cmd2_id: ax25_frame.payload.ax25_info.body.commands[1].id
  :field cmd2_rel_time: ax25_frame.payload.ax25_info.body.commands[1].rel_time
  :field cmd3_dest: ax25_frame.payload.ax25_info.body.commands[2].dest
  :field cmd3_id: ax25_frame.payload.ax25_info.body.commands[2].id
  :field cmd3_rel_time: ax25_frame.payload.ax25_info.body.commands[2].rel_time
  :field cmd4_dest: ax25_frame.payload.ax25_info.body.commands[3].dest
  :field cmd4_id: ax25_frame.payload.ax25_info.body.commands[3].id
  :field cmd4_rel_time: ax25_frame.payload.ax25_info.body.commands[3].rel_time
  :field cmd5_dest: ax25_frame.payload.ax25_info.body.commands[4].dest
  :field cmd5_id: ax25_frame.payload.ax25_info.body.commands[4].id
  :field cmd5_rel_time: ax25_frame.payload.ax25_info.body.commands[4].rel_time
  :field cmd6_dest: ax25_frame.payload.ax25_info.body.commands[5].dest
  :field cmd6_id: ax25_frame.payload.ax25_info.body.commands[5].id
  :field cmd6_rel_time: ax25_frame.payload.ax25_info.body.commands[5].rel_time
  :field cmd7_dest: ax25_frame.payload.ax25_info.body.commands[6].dest
  :field cmd7_id: ax25_frame.payload.ax25_info.body.commands[6].id
  :field cmd7_rel_time: ax25_frame.payload.ax25_info.body.commands[6].rel_time
  :field cmd8_dest: ax25_frame.payload.ax25_info.body.commands[7].dest
  :field cmd8_id: ax25_frame.payload.ax25_info.body.commands[7].id
  :field cmd8_rel_time: ax25_frame.payload.ax25_info.body.commands[7].rel_time
  :field cmd9_dest: ax25_frame.payload.ax25_info.body.commands[8].dest
  :field cmd9_id: ax25_frame.payload.ax25_info.body.commands[8].id
  :field cmd9_rel_time: ax25_frame.payload.ax25_info.body.commands[8].rel_time
  :field cmd10_dest: ax25_frame.payload.ax25_info.body.commands[9].dest
  :field cmd10_id: ax25_frame.payload.ax25_info.body.commands[9].id
  :field cmd10_rel_time: ax25_frame.payload.ax25_info.body.commands[9].rel_time
  :field cmd11_dest: ax25_frame.payload.ax25_info.body.commands[10].dest
  :field cmd11_id: ax25_frame.payload.ax25_info.body.commands[10].id
  :field cmd11_rel_time: ax25_frame.payload.ax25_info.body.commands[10].rel_time
  :field cmd12_dest: ax25_frame.payload.ax25_info.body.commands[11].dest
  :field cmd12_id: ax25_frame.payload.ax25_info.body.commands[11].id
  :field cmd12_rel_time: ax25_frame.payload.ax25_info.body.commands[11].rel_time
  :field cmd13_dest: ax25_frame.payload.ax25_info.body.commands[12].dest
  :field cmd13_id: ax25_frame.payload.ax25_info.body.commands[12].id
  :field cmd13_rel_time: ax25_frame.payload.ax25_info.body.commands[12].rel_time
  :field cmd14_dest: ax25_frame.payload.ax25_info.body.commands[13].dest
  :field cmd14_id: ax25_frame.payload.ax25_info.body.commands[13].id
  :field cmd14_rel_time: ax25_frame.payload.ax25_info.body.commands[13].rel_time
  :field cmd_pos: ax25_frame.payload.ax25_info.body.cmd_pos
  :field cmd_params: ax25_frame.payload.ax25_info.body.cmd_params.b64encstring.data_b64_encoded
  :field packet_no: ax25_frame.payload.ax25_info.body.packet_no
  :field total_packets: ax25_frame.payload.ax25_info.body.total_packets
  :field s1_time_ms: ax25_frame.payload.ax25_info.body.samples[0].time_ms
  :field s2_time_ms: ax25_frame.payload.ax25_info.body.samples[1].time_ms
  :field s3_time_ms: ax25_frame.payload.ax25_info.body.samples[2].time_ms
  :field s4_time_ms: ax25_frame.payload.ax25_info.body.samples[3].time_ms
  :field s5_time_ms: ax25_frame.payload.ax25_info.body.samples[4].time_ms
  :field s6_time_ms: ax25_frame.payload.ax25_info.body.samples[5].time_ms
  :field s7_time_ms: ax25_frame.payload.ax25_info.body.samples[6].time_ms
  :field s8_time_ms: ax25_frame.payload.ax25_info.body.samples[7].time_ms
  :field s9_time_ms: ax25_frame.payload.ax25_info.body.samples[8].time_ms
  :field s10_time_ms: ax25_frame.payload.ax25_info.body.samples[9].time_ms
  :field s11_time_ms: ax25_frame.payload.ax25_info.body.samples[10].time_ms
  :field s12_time_ms: ax25_frame.payload.ax25_info.body.samples[11].time_ms
  :field s1_fuse_current: ax25_frame.payload.ax25_info.body.samples[0].fuse_current
  :field s2_fuse_current: ax25_frame.payload.ax25_info.body.samples[1].fuse_current
  :field s3_fuse_current: ax25_frame.payload.ax25_info.body.samples[2].fuse_current
  :field s4_fuse_current: ax25_frame.payload.ax25_info.body.samples[3].fuse_current
  :field s5_fuse_current: ax25_frame.payload.ax25_info.body.samples[4].fuse_current
  :field s6_fuse_current: ax25_frame.payload.ax25_info.body.samples[5].fuse_current
  :field s7_fuse_current: ax25_frame.payload.ax25_info.body.samples[6].fuse_current
  :field s8_fuse_current: ax25_frame.payload.ax25_info.body.samples[7].fuse_current
  :field s9_fuse_current: ax25_frame.payload.ax25_info.body.samples[8].fuse_current
  :field s10_fuse_current: ax25_frame.payload.ax25_info.body.samples[9].fuse_current
  :field s11_fuse_current: ax25_frame.payload.ax25_info.body.samples[10].fuse_current
  :field s12_fuse_current: ax25_frame.payload.ax25_info.body.samples[11].fuse_current
  :field s1_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[0].fuse_voltage
  :field s2_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[1].fuse_voltage
  :field s3_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[2].fuse_voltage
  :field s4_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[3].fuse_voltage
  :field s5_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[4].fuse_voltage
  :field s6_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[5].fuse_voltage
  :field s7_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[6].fuse_voltage
  :field s8_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[7].fuse_voltage
  :field s9_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[8].fuse_voltage
  :field s10_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[9].fuse_voltage
  :field s11_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[10].fuse_voltage
  :field s12_fuse_voltage: ax25_frame.payload.ax25_info.body.samples[11].fuse_voltage
  :field s1_gyro_x: ax25_frame.payload.ax25_info.body.samples[0].gyro_x
  :field s2_gyro_x: ax25_frame.payload.ax25_info.body.samples[1].gyro_x
  :field s3_gyro_x: ax25_frame.payload.ax25_info.body.samples[2].gyro_x
  :field s4_gyro_x: ax25_frame.payload.ax25_info.body.samples[3].gyro_x
  :field s5_gyro_x: ax25_frame.payload.ax25_info.body.samples[4].gyro_x
  :field s6_gyro_x: ax25_frame.payload.ax25_info.body.samples[5].gyro_x
  :field s7_gyro_x: ax25_frame.payload.ax25_info.body.samples[6].gyro_x
  :field s8_gyro_x: ax25_frame.payload.ax25_info.body.samples[7].gyro_x
  :field s9_gyro_x: ax25_frame.payload.ax25_info.body.samples[8].gyro_x
  :field s10_gyro_x: ax25_frame.payload.ax25_info.body.samples[9].gyro_x
  :field s11_gyro_x: ax25_frame.payload.ax25_info.body.samples[10].gyro_x
  :field s12_gyro_x: ax25_frame.payload.ax25_info.body.samples[11].gyro_x
  :field s1_gyro_y: ax25_frame.payload.ax25_info.body.samples[0].gyro_y
  :field s2_gyro_y: ax25_frame.payload.ax25_info.body.samples[1].gyro_y
  :field s3_gyro_y: ax25_frame.payload.ax25_info.body.samples[2].gyro_y
  :field s4_gyro_y: ax25_frame.payload.ax25_info.body.samples[3].gyro_y
  :field s5_gyro_y: ax25_frame.payload.ax25_info.body.samples[4].gyro_y
  :field s6_gyro_y: ax25_frame.payload.ax25_info.body.samples[5].gyro_y
  :field s7_gyro_y: ax25_frame.payload.ax25_info.body.samples[6].gyro_y
  :field s8_gyro_y: ax25_frame.payload.ax25_info.body.samples[7].gyro_y
  :field s9_gyro_y: ax25_frame.payload.ax25_info.body.samples[8].gyro_y
  :field s10_gyro_y: ax25_frame.payload.ax25_info.body.samples[9].gyro_y
  :field s11_gyro_y: ax25_frame.payload.ax25_info.body.samples[10].gyro_y
  :field s12_gyro_y: ax25_frame.payload.ax25_info.body.samples[11].gyro_y
  :field s1_gyro_z: ax25_frame.payload.ax25_info.body.samples[0].gyro_z
  :field s2_gyro_z: ax25_frame.payload.ax25_info.body.samples[1].gyro_z
  :field s3_gyro_z: ax25_frame.payload.ax25_info.body.samples[2].gyro_z
  :field s4_gyro_z: ax25_frame.payload.ax25_info.body.samples[3].gyro_z
  :field s5_gyro_z: ax25_frame.payload.ax25_info.body.samples[4].gyro_z
  :field s6_gyro_z: ax25_frame.payload.ax25_info.body.samples[5].gyro_z
  :field s7_gyro_z: ax25_frame.payload.ax25_info.body.samples[6].gyro_z
  :field s8_gyro_z: ax25_frame.payload.ax25_info.body.samples[7].gyro_z
  :field s9_gyro_z: ax25_frame.payload.ax25_info.body.samples[8].gyro_z
  :field s10_gyro_z: ax25_frame.payload.ax25_info.body.samples[9].gyro_z
  :field s11_gyro_z: ax25_frame.payload.ax25_info.body.samples[10].gyro_z
  :field s12_gyro_z: ax25_frame.payload.ax25_info.body.samples[11].gyro_z
  :field s13_time_ms: ax25_frame.payload.ax25_info.body.samples[12].time_ms
  :field s14_time_ms: ax25_frame.payload.ax25_info.body.samples[13].time_ms
  :field s1_acc_x: ax25_frame.payload.ax25_info.body.samples[0].acc_x
  :field s2_acc_x: ax25_frame.payload.ax25_info.body.samples[1].acc_x
  :field s3_acc_x: ax25_frame.payload.ax25_info.body.samples[2].acc_x
  :field s4_acc_x: ax25_frame.payload.ax25_info.body.samples[3].acc_x
  :field s5_acc_x: ax25_frame.payload.ax25_info.body.samples[4].acc_x
  :field s6_acc_x: ax25_frame.payload.ax25_info.body.samples[5].acc_x
  :field s7_acc_x: ax25_frame.payload.ax25_info.body.samples[6].acc_x
  :field s8_acc_x: ax25_frame.payload.ax25_info.body.samples[7].acc_x
  :field s9_acc_x: ax25_frame.payload.ax25_info.body.samples[8].acc_x
  :field s10_acc_x: ax25_frame.payload.ax25_info.body.samples[9].acc_x
  :field s11_acc_x: ax25_frame.payload.ax25_info.body.samples[10].acc_x
  :field s12_acc_x: ax25_frame.payload.ax25_info.body.samples[11].acc_x
  :field s13_acc_x: ax25_frame.payload.ax25_info.body.samples[12].acc_x
  :field s14_acc_x: ax25_frame.payload.ax25_info.body.samples[13].acc_x
  :field s1_acc_y: ax25_frame.payload.ax25_info.body.samples[0].acc_y
  :field s2_acc_y: ax25_frame.payload.ax25_info.body.samples[1].acc_y
  :field s3_acc_y: ax25_frame.payload.ax25_info.body.samples[2].acc_y
  :field s4_acc_y: ax25_frame.payload.ax25_info.body.samples[3].acc_y
  :field s5_acc_y: ax25_frame.payload.ax25_info.body.samples[4].acc_y
  :field s6_acc_y: ax25_frame.payload.ax25_info.body.samples[5].acc_y
  :field s7_acc_y: ax25_frame.payload.ax25_info.body.samples[6].acc_y
  :field s8_acc_y: ax25_frame.payload.ax25_info.body.samples[7].acc_y
  :field s9_acc_y: ax25_frame.payload.ax25_info.body.samples[8].acc_y
  :field s10_acc_y: ax25_frame.payload.ax25_info.body.samples[9].acc_y
  :field s11_acc_y: ax25_frame.payload.ax25_info.body.samples[10].acc_y
  :field s12_acc_y: ax25_frame.payload.ax25_info.body.samples[11].acc_y
  :field s13_acc_y: ax25_frame.payload.ax25_info.body.samples[12].acc_y
  :field s14_acc_y: ax25_frame.payload.ax25_info.body.samples[13].acc_y
  :field s1_acc_z: ax25_frame.payload.ax25_info.body.samples[0].acc_z
  :field s2_acc_z: ax25_frame.payload.ax25_info.body.samples[1].acc_z
  :field s3_acc_z: ax25_frame.payload.ax25_info.body.samples[2].acc_z
  :field s4_acc_z: ax25_frame.payload.ax25_info.body.samples[3].acc_z
  :field s5_acc_z: ax25_frame.payload.ax25_info.body.samples[4].acc_z
  :field s6_acc_z: ax25_frame.payload.ax25_info.body.samples[5].acc_z
  :field s7_acc_z: ax25_frame.payload.ax25_info.body.samples[6].acc_z
  :field s8_acc_z: ax25_frame.payload.ax25_info.body.samples[7].acc_z
  :field s9_acc_z: ax25_frame.payload.ax25_info.body.samples[8].acc_z
  :field s10_acc_z: ax25_frame.payload.ax25_info.body.samples[9].acc_z
  :field s11_acc_z: ax25_frame.payload.ax25_info.body.samples[10].acc_z
  :field s12_acc_z: ax25_frame.payload.ax25_info.body.samples[11].acc_z
  :field s13_acc_z: ax25_frame.payload.ax25_info.body.samples[12].acc_z
  :field s14_acc_z: ax25_frame.payload.ax25_info.body.samples[13].acc_z
  :field deploy_data: ax25_frame.payload.ax25_info.body.deploy_data.b64encstring.data_b64_encoded
  :field s1_current: ax25_frame.payload.ax25_info.body.samples[0].current
  :field s2_current: ax25_frame.payload.ax25_info.body.samples[1].current
  :field s3_current: ax25_frame.payload.ax25_info.body.samples[2].current
  :field s4_current: ax25_frame.payload.ax25_info.body.samples[3].current
  :field s5_current: ax25_frame.payload.ax25_info.body.samples[4].current
  :field s6_current: ax25_frame.payload.ax25_info.body.samples[5].current
  :field s7_current: ax25_frame.payload.ax25_info.body.samples[6].current
  :field s8_current: ax25_frame.payload.ax25_info.body.samples[7].current
  :field s9_current: ax25_frame.payload.ax25_info.body.samples[8].current
  :field s10_current: ax25_frame.payload.ax25_info.body.samples[9].current
  :field s11_current: ax25_frame.payload.ax25_info.body.samples[10].current
  :field s12_current: ax25_frame.payload.ax25_info.body.samples[11].current
  :field s13_current: ax25_frame.payload.ax25_info.body.samples[12].current
  :field s14_current: ax25_frame.payload.ax25_info.body.samples[13].current
  :field s15_current: ax25_frame.payload.ax25_info.body.samples[14].current
  :field s16_current: ax25_frame.payload.ax25_info.body.samples[15].current
  :field s17_current: ax25_frame.payload.ax25_info.body.samples[16].current
  :field s18_current: ax25_frame.payload.ax25_info.body.samples[17].current
  :field s19_current: ax25_frame.payload.ax25_info.body.samples[18].current
  :field s20_current: ax25_frame.payload.ax25_info.body.samples[19].current
  :field s21_current: ax25_frame.payload.ax25_info.body.samples[20].current
  :field s22_current: ax25_frame.payload.ax25_info.body.samples[21].current
  :field s23_current: ax25_frame.payload.ax25_info.body.samples[22].current
  :field s24_current: ax25_frame.payload.ax25_info.body.samples[23].current
  :field s25_current: ax25_frame.payload.ax25_info.body.samples[24].current
  :field s26_current: ax25_frame.payload.ax25_info.body.samples[25].current
  :field s27_current: ax25_frame.payload.ax25_info.body.samples[26].current
  :field s28_current: ax25_frame.payload.ax25_info.body.samples[27].current
  :field s29_current: ax25_frame.payload.ax25_info.body.samples[28].current
  :field s30_current: ax25_frame.payload.ax25_info.body.samples[29].current
  :field s31_current: ax25_frame.payload.ax25_info.body.samples[30].current
  :field s32_current: ax25_frame.payload.ax25_info.body.samples[31].current
  :field s33_current: ax25_frame.payload.ax25_info.body.samples[32].current
  :field s34_current: ax25_frame.payload.ax25_info.body.samples[33].current
  :field s35_current: ax25_frame.payload.ax25_info.body.samples[34].current
  :field s36_current: ax25_frame.payload.ax25_info.body.samples[35].current
  :field s37_current: ax25_frame.payload.ax25_info.body.samples[36].current
  :field s38_current: ax25_frame.payload.ax25_info.body.samples[37].current
  :field s39_current: ax25_frame.payload.ax25_info.body.samples[38].current
  :field s40_current: ax25_frame.payload.ax25_info.body.samples[39].current
  :field s41_current: ax25_frame.payload.ax25_info.body.samples[40].current
  :field s42_current: ax25_frame.payload.ax25_info.body.samples[41].current
  :field s43_current: ax25_frame.payload.ax25_info.body.samples[42].current
  :field s44_current: ax25_frame.payload.ax25_info.body.samples[43].current
  :field s45_current: ax25_frame.payload.ax25_info.body.samples[44].current
  :field s46_current: ax25_frame.payload.ax25_info.body.samples[45].current
  :field s47_current: ax25_frame.payload.ax25_info.body.samples[46].current
  :field s48_current: ax25_frame.payload.ax25_info.body.samples[47].current
  :field s49_current: ax25_frame.payload.ax25_info.body.samples[48].current
  :field s1_voltage: ax25_frame.payload.ax25_info.body.samples[0].voltage
  :field s2_voltage: ax25_frame.payload.ax25_info.body.samples[1].voltage
  :field s3_voltage: ax25_frame.payload.ax25_info.body.samples[2].voltage
  :field s4_voltage: ax25_frame.payload.ax25_info.body.samples[3].voltage
  :field s5_voltage: ax25_frame.payload.ax25_info.body.samples[4].voltage
  :field s6_voltage: ax25_frame.payload.ax25_info.body.samples[5].voltage
  :field s7_voltage: ax25_frame.payload.ax25_info.body.samples[6].voltage
  :field s8_voltage: ax25_frame.payload.ax25_info.body.samples[7].voltage
  :field s9_voltage: ax25_frame.payload.ax25_info.body.samples[8].voltage
  :field s10_voltage: ax25_frame.payload.ax25_info.body.samples[9].voltage
  :field s11_voltage: ax25_frame.payload.ax25_info.body.samples[10].voltage
  :field s12_voltage: ax25_frame.payload.ax25_info.body.samples[11].voltage
  :field s13_voltage: ax25_frame.payload.ax25_info.body.samples[12].voltage
  :field s14_voltage: ax25_frame.payload.ax25_info.body.samples[13].voltage
  :field s15_voltage: ax25_frame.payload.ax25_info.body.samples[14].voltage
  :field s16_voltage: ax25_frame.payload.ax25_info.body.samples[15].voltage
  :field s17_voltage: ax25_frame.payload.ax25_info.body.samples[16].voltage
  :field s18_voltage: ax25_frame.payload.ax25_info.body.samples[17].voltage
  :field s19_voltage: ax25_frame.payload.ax25_info.body.samples[18].voltage
  :field s20_voltage: ax25_frame.payload.ax25_info.body.samples[19].voltage
  :field s21_voltage: ax25_frame.payload.ax25_info.body.samples[20].voltage
  :field s22_voltage: ax25_frame.payload.ax25_info.body.samples[21].voltage
  :field s23_voltage: ax25_frame.payload.ax25_info.body.samples[22].voltage
  :field s24_voltage: ax25_frame.payload.ax25_info.body.samples[23].voltage
  :field s25_voltage: ax25_frame.payload.ax25_info.body.samples[24].voltage
  :field s26_voltage: ax25_frame.payload.ax25_info.body.samples[25].voltage
  :field s27_voltage: ax25_frame.payload.ax25_info.body.samples[26].voltage
  :field s28_voltage: ax25_frame.payload.ax25_info.body.samples[27].voltage
  :field s29_voltage: ax25_frame.payload.ax25_info.body.samples[28].voltage
  :field s30_voltage: ax25_frame.payload.ax25_info.body.samples[29].voltage
  :field s31_voltage: ax25_frame.payload.ax25_info.body.samples[30].voltage
  :field s32_voltage: ax25_frame.payload.ax25_info.body.samples[31].voltage
  :field s33_voltage: ax25_frame.payload.ax25_info.body.samples[32].voltage
  :field s34_voltage: ax25_frame.payload.ax25_info.body.samples[33].voltage
  :field s35_voltage: ax25_frame.payload.ax25_info.body.samples[34].voltage
  :field s36_voltage: ax25_frame.payload.ax25_info.body.samples[35].voltage
  :field s37_voltage: ax25_frame.payload.ax25_info.body.samples[36].voltage
  :field s38_voltage: ax25_frame.payload.ax25_info.body.samples[37].voltage
  :field s39_voltage: ax25_frame.payload.ax25_info.body.samples[38].voltage
  :field s40_voltage: ax25_frame.payload.ax25_info.body.samples[39].voltage
  :field s41_voltage: ax25_frame.payload.ax25_info.body.samples[40].voltage
  :field s42_voltage: ax25_frame.payload.ax25_info.body.samples[41].voltage
  :field s43_voltage: ax25_frame.payload.ax25_info.body.samples[42].voltage
  :field s44_voltage: ax25_frame.payload.ax25_info.body.samples[43].voltage
  :field s45_voltage: ax25_frame.payload.ax25_info.body.samples[44].voltage
  :field s46_voltage: ax25_frame.payload.ax25_info.body.samples[45].voltage
  :field s47_voltage: ax25_frame.payload.ax25_info.body.samples[46].voltage
  :field s48_voltage: ax25_frame.payload.ax25_info.body.samples[47].voltage
  :field s49_voltage: ax25_frame.payload.ax25_info.body.samples[48].voltage
  :field file_list: ax25_frame.payload.ax25_info.body.file_list.b64encstring.data_b64_encoded
  :field data: ax25_frame.payload.ax25_info.body.data.b64encstring.data_b64_encoded
  :field crc: ax25_frame.payload.ax25_info.crc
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
        valid:
          any-of:
            - '"JS1YNU"'
            - '"JS1YRU"'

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
        size-eos: true

  ui_frame:
    seq:
      - id: pid
        type: u1
      - id: ax25_info
        type: telemetry_packet
        size-eos: true

  telemetry_packet:
    seq:
      - id: header
        type: header
      - id: body
        type:
          switch-on: header.telemetry_id
          cases:
            1: body_id1
            65: body_id65
            100: body_id100
            130: body_id130
            66: body_id66
            2: body_id2
            4: body_id4
            5: body_id5
            7: body_id7
            8: body_id8
            9: body_id9
            10: body_id10
            67: body_id67
            68: body_id68
            _: body_unknown
        doc: 'Telemetry body, selected by the telemetry ID'
      - id: crc
        type: u2
        doc: |
          Footer: 2-byte CRC. Not described in the specification text; observed
          to be CRC-16/XMODEM (poly 0x1021, init 0) computed over the bytes from
          gen_timing to the end of the data section, i.e. excluding packet_length

  header:
    seq:
      - id: packet_length
        type: u1
        doc: 'Packet length'
      - id: gen_timing
        type: u1
        doc: 'Generation timing (0xFE=via DR, 0xFF=real time)'
      - id: telemetry_id
        type: u1
        doc: 'Telemetry ID'
      - id: telemetry_count
        type: u1
        doc: 'Telemetry transmitted count'
      - id: onboard_unix_time
        type: u4be
        doc: 'Satellite internal time (UNIX seconds, UTC)'
      - id: cmd_id
        type: u1
        doc: 'Received command ID'
      - id: cmd_status
        type: u1
        doc: 'Command execution status'
      - id: cmd_error
        type: u1
        doc: 'Command error status'
      - id: cmd_recv_count
        type: u1
        doc: 'Commands received'

  body_id1:
    seq:
      - id: last_cmd_dest
        type: u1
        doc: 'Destination of last received command (3=RasPi, 4=MOBC, 5=ADCS)'
      - id: telemetry_kind
        type: u1
        doc: 'Telemetry kind (0=normal, 1=response)'
      - id: mode_transition
        type: u1
        doc: 'MOBC mode transition (0=done, 1=in progress)'
      - id: mobc_mode
        type: u1
        doc: 'MOBC mode (0=Safe, 1=Normal, 2=Survival, 6=Initial)'
      - id: master_cycle
        type: u4be
        doc: 'Master cycle (s since last MOBC reset) [s]'
      - id: mobc_reboot_count
        type: u1
        doc: 'MOBC reboot count'
      - id: rx_mcu_reboot_count
        type: u1
        doc: 'RX microcontroller reboot count'
      - id: pending_cmd_count
        type: u1
        doc: 'Pending scheduled commands'
      - id: pwr_ctx
        type: b2
        doc: 'Power state: C-band transmitter (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_mast
        type: b2
        doc: 'Power state: Extension MAST (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_adcs
        type: b2
        doc: 'Power state: ADCS board (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_raspi
        type: b2
        doc: 'Power state: Camera RasPi (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_fuse
        type: b2
        doc: 'Power state: Fuse system (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_ch_c
        type: b2
        doc: 'Power state: CH_C (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_ch_e
        type: b2
        doc: 'Power state: CH_E (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_rx
        type: b2
        doc: 'Power state: Receiver (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_bus_tx
        type: b2
        doc: 'Power state: Bus transmitter (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_bus_if
        type: b2
        doc: 'Power state: Bus comm interface (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: pwr_imu
        type: b2
        doc: 'Power state: IMU (0=OFF,1=ON,2=RESET,3=ERROR; digit order per specification, unconfirmed)'
      - id: unused_25
        type: b2
        doc: 'Unused'
      - id: battery_voltage
        type: f4be
        doc: 'Battery voltage [V]'
      - id: battery_current
        type: f4be
        doc: 'Battery current [mA]'
      - id: sap_current_y_pm_raw
        type: u1
        doc: 'SAP current Y+/Y- face [mA] (raw)'
      - id: sap_current_x_m_raw
        type: u1
        doc: 'SAP current X- face [mA] (raw)'
      - id: sap_current_z_p_raw
        type: u1
        doc: 'SAP current Z+ face [mA] (raw)'
      - id: sap_current_z_m_raw
        type: u1
        doc: 'SAP current Z- face [mA] (raw)'
      - id: sap_current_tfsc_raw
        type: u1
        doc: 'SAP current thin-film solar cell [mA] (raw)'
      - id: sap_voltage_y_x_raw
        type: u1
        doc: 'SAP voltage Y+/Y-/X- faces [V] (raw)'
      - id: sap_voltage_z_pm_raw
        type: u1
        doc: 'SAP voltage Z+/Z- faces [V] (raw)'
      - id: sap_voltage_tfsc_raw
        type: u1
        doc: 'SAP voltage thin-film solar cell [V] (raw)'
      - id: tfsc_mission_current_raw
        type: u1
        doc: 'Thin-film solar cell current during mission [mA] (raw)'
      - id: tfsc_mission_voltage_raw
        type: u1
        doc: 'Thin-film solar cell voltage during mission [V] (raw)'
      - id: ctx_current_raw
        type: u1
        doc: 'C-band transmitter current [mA] (raw)'
      - id: ctx_voltage_raw
        type: u1
        doc: 'C-band transmitter voltage [V] (raw)'
      - id: mast_current_raw
        type: u1
        doc: 'Extension MAST current [mA] (raw)'
      - id: mast_voltage_raw
        type: u1
        doc: 'Extension MAST voltage [V] (raw)'
      - id: adcs_current_raw
        type: u1
        doc: 'ADCS board current [mA] (raw)'
      - id: adcs_voltage_raw
        type: u1
        doc: 'ADCS board voltage [V] (raw)'
      - id: msn_current_raw
        type: u1
        doc: 'MSN board current [mA] (raw)'
      - id: msn_voltage_raw
        type: u1
        doc: 'MSN board voltage [V] (raw)'
      - id: fuse_current_raw
        type: u1
        doc: 'Fuse system current [mA] (raw)'
      - id: fuse_voltage_raw
        type: u1
        doc: 'Fuse system voltage [V] (raw)'
      - id: ch_c_current_raw
        type: u1
        doc: 'CH_C current [mA] (raw)'
      - id: ch_c_voltage_raw
        type: u1
        doc: 'CH_C voltage [V] (raw)'
      - id: bus_current_raw
        type: u1
        doc: 'Bus communication unit current [mA] (raw)'
      - id: bus_voltage_raw
        type: u1
        doc: 'Bus communication unit voltage [V] (raw)'
      - id: unreg_line_current_raw
        type: u1
        doc: 'MOBC unregulated power line current [mA] (raw)'
      - id: dcdc5v_line_current_raw
        type: u1
        doc: 'DCDC 5V power line current [mA] (raw)'
      - id: uvc_enabled
        type: u1
        doc: 'UVC enabled (0=disabled, 1=enabled)'
      - id: uvc_level
        type: u1
        doc: 'UVC level (0=normal, 1=level 1, 2=level 2, 3=normal recovery, 4=level 1 recovery)'
      - id: uvc_threshold_1_raw
        type: u1
        doc: 'UVC threshold 1: recovery to normal-recovery state [V] (raw)'
      - id: uvc_threshold_2_raw
        type: u1
        doc: 'UVC threshold 2: recovery from level 2 to level-1 recovery [V] (raw)'
      - id: uvc_threshold_3_raw
        type: u1
        doc: 'UVC threshold 3: drop from normal to level 1 [V] (raw)'
      - id: uvc_threshold_4_raw
        type: u1
        doc: 'UVC threshold 4: drop to level 2 [V] (raw)'
      - id: pdu_system
        type: u1
        doc: 'PDU power system (0=A, 1=B)'
      - id: temp_structure_ym
        type: u1
        doc: 'Temperature Structure Y- face (raw; the specification gives no conversion)'
      - id: temp_tfsc1
        type: u1
        doc: 'Temperature Thin-film solar cell 1 (raw; the specification gives no conversion)'
      - id: temp_tfsc2
        type: u1
        doc: 'Temperature Thin-film solar cell 2 (raw; the specification gives no conversion)'
      - id: temp_battery
        type: u1
        doc: 'Temperature Battery (raw; the specification gives no conversion)'
      - id: temp_adcs
        type: u1
        doc: 'Temperature ADCS board (raw; the specification gives no conversion)'
      - id: temp_ctx
        type: u1
        doc: 'Temperature C-band transmitter (raw; the specification gives no conversion)'
      - id: temp_raspi
        type: u1
        doc: 'Temperature RasPi (raw; the specification gives no conversion)'
      - id: temp_msn
        type: u1
        doc: 'Temperature Mission board (raw; the specification gives no conversion)'
      - id: temp_mast_motor
        type: u1
        doc: 'Temperature MAST motor (raw; the specification gives no conversion)'
      - id: temp_uhf_tx
        type: u1
        doc: 'Temperature UHF transmitter (raw; the specification gives no conversion)'
      - id: temp_mobc1
        type: u1
        doc: 'Temperature MOBC 1 (raw; the specification gives no conversion)'
      - id: temp_mobc2
        type: u1
        doc: 'Temperature MOBC 2 (raw; the specification gives no conversion)'
      - id: temp_mobc_imu
        type: u1
        doc: 'Temperature IMU on MOBC (raw; the specification gives no conversion)'
      - id: gyro_x
        type: f4be
        doc: 'Angular rate about X axis (MOBC IMU) [deg/s]'
      - id: gyro_y
        type: f4be
        doc: 'Angular rate about Y axis (MOBC IMU) [deg/s]'
      - id: gyro_z
        type: f4be
        doc: 'Angular rate about Z axis (MOBC IMU) [deg/s]'
      - id: latitude_deg
        type: f4be
        doc: 'Latitude (the specification text also calls it longitude) [deg]'
      - id: orbit_calc_enabled
        type: u1
        doc: 'MOBC orbit calculation enabled (0=disabled, 1=enabled)'
      - id: rssi
        type: u1
        doc: 'RSSI (relative, no unit)'
      - id: ctx_tlm_count
        type: u1
        doc: 'C-band telemetry packets sent'
      - id: ctx_op_mode
        type: base64
        size: 2
        doc: 'C-band operation mode'
      - id: ctx_tx_power
        type: u1
        doc: 'C-band TX power'
      - id: ctx_tx_mode
        type: base64
        size: 2
        doc: 'C-band TX mode'
      - id: ctx_tlm_enabled
        type: u1
        doc: 'C-band telemetry enabled (0=disabled, 1=enabled)'
      - id: mast_encoder
        type: u2be
        doc: 'Extension MAST encoder value'
      - id: fram_block_cmd_id
        type: u1
        doc: 'FRAM block command ID'
      - id: fram_block_cmd_pos
        type: u1
        doc: 'Command position in FRAM block command'
      - id: hk_dr_sector
        type: u1
        doc: 'HK_DR write sector'
      - id: hk_dr_packet
        type: u1
        doc: 'HK_DR write packet'
      - id: msn_dr_sector
        type: u1
        doc: 'MSN_DR write sector'
      - id: msn_dr_packet
        type: u1
        doc: 'MSN_DR write packet'
      - id: dr_delete_enabled
        type: u1
        doc: 'DR delete enabled'
      - id: dr_timetag_enabled
        type: u1
        doc: 'DR time tag enabled'
    instances:
      sap_current_y_pm:
        value: sap_current_y_pm_raw * 11.764
        doc: 'SAP current Y+/Y- face [mA]'
      sap_current_x_m:
        value: sap_current_x_m_raw * 11.764
        doc: 'SAP current X- face [mA]'
      sap_current_z_p:
        value: sap_current_z_p_raw * 11.764
        doc: 'SAP current Z+ face [mA]'
      sap_current_z_m:
        value: sap_current_z_m_raw * 11.764
        doc: 'SAP current Z- face [mA]'
      sap_current_tfsc:
        value: sap_current_tfsc_raw * 11.764
        doc: 'SAP current thin-film solar cell [mA]'
      sap_voltage_y_x:
        value: sap_voltage_y_x_raw * 0.0625
        doc: 'SAP voltage Y+/Y-/X- faces [V]'
      sap_voltage_z_pm:
        value: sap_voltage_z_pm_raw * 0.0625
        doc: 'SAP voltage Z+/Z- faces [V]'
      sap_voltage_tfsc:
        value: sap_voltage_tfsc_raw * 0.0625
        doc: 'SAP voltage thin-film solar cell [V]'
      tfsc_mission_current:
        value: tfsc_mission_current_raw * 0.3906
        doc: 'Thin-film solar cell current during mission [mA]'
      tfsc_mission_voltage:
        value: tfsc_mission_voltage_raw * 0.1172
        doc: 'Thin-film solar cell voltage during mission [V]'
      ctx_current:
        value: ctx_current_raw * 11.765
        doc: 'C-band transmitter current [mA]'
      ctx_voltage:
        value: ctx_voltage_raw * 0.0625
        doc: 'C-band transmitter voltage [V]'
      mast_current:
        value: mast_current_raw * 11.765
        doc: 'Extension MAST current [mA]'
      mast_voltage:
        value: mast_voltage_raw * 0.0625
        doc: 'Extension MAST voltage [V]'
      adcs_current:
        value: adcs_current_raw * 11.765
        doc: 'ADCS board current [mA]'
      adcs_voltage:
        value: adcs_voltage_raw * 0.0625
        doc: 'ADCS board voltage [V]'
      msn_current:
        value: msn_current_raw * 11.765
        doc: 'MSN board current [mA]'
      msn_voltage:
        value: msn_voltage_raw * 0.0625
        doc: 'MSN board voltage [V]'
      fuse_current:
        value: fuse_current_raw * 11.765
        doc: 'Fuse system current [mA]'
      fuse_voltage:
        value: fuse_voltage_raw * 0.0625
        doc: 'Fuse system voltage [V]'
      ch_c_current:
        value: ch_c_current_raw * 11.765
        doc: 'CH_C current [mA]'
      ch_c_voltage:
        value: ch_c_voltage_raw * 0.0625
        doc: 'CH_C voltage [V]'
      bus_current:
        value: bus_current_raw * 11.765
        doc: 'Bus communication unit current [mA]'
      bus_voltage:
        value: bus_voltage_raw * 0.0625
        doc: 'Bus communication unit voltage [V]'
      unreg_line_current:
        value: unreg_line_current_raw * 11.765
        doc: 'MOBC unregulated power line current [mA]'
      dcdc5v_line_current:
        value: dcdc5v_line_current_raw * 11.765
        doc: 'DCDC 5V power line current [mA]'
      uvc_threshold_1:
        value: uvc_threshold_1_raw * 0.1
        doc: 'UVC threshold 1: recovery to normal-recovery state [V]'
      uvc_threshold_2:
        value: uvc_threshold_2_raw * 0.1
        doc: 'UVC threshold 2: recovery from level 2 to level-1 recovery [V]'
      uvc_threshold_3:
        value: uvc_threshold_3_raw * 0.1
        doc: 'UVC threshold 3: drop from normal to level 1 [V]'
      uvc_threshold_4:
        value: uvc_threshold_4_raw * 0.1
        doc: 'UVC threshold 4: drop to level 2 [V]'

  body_id65:
    seq:
      - id: tlm_interval_s
        type: u4be
        doc: 'Telemetry transmit interval [s]'
      - id: raspi_ic_temp_c
        type: u1
        doc: 'RasPi IC temperature [°C]'
      - id: throttle_status
        type: u1
        doc: 'Throttling state (0=normal, 1=throttling)'
      - id: sd_img_count
        type: u2be
        doc: 'Image files on SD card'
      - id: sd_video_count
        type: u2be
        doc: 'Video files on SD card'
      - id: sd_total_count
        type: u2be
        doc: 'Images and videos on SD card (total)'
      - id: sd_free_mb
        type: u2be
        doc: 'SD card free space (MB) [MB]'
      - id: sd_free_kb
        type: u2be
        doc: 'SD card free space (KB) [KB]'
      - id: sd_total_size_mb
        type: u2be
        doc: 'SD card total size (MB) [MB]'
      - id: sd_total_size_kb
        type: u2be
        doc: 'SD card total size (KB) [KB]'
      - id: raspi_reboot_count
        type: u2be
        doc: 'RasPi restart count'

  body_id100:
    seq:
      - id: adcs_mode
        type: u1
        doc: 'ADCS mode'
      - id: adcs_mode_trans
        type: u1
        doc: 'ADCS mode transition state (0=done, 1=in transition)'
      - id: adcs_reboot_count
        type: u1
        doc: 'ADCS restart count'
      - id: att_prop_time
        type: u4be
        doc: 'Attitude propagation time [s]'
      - id: quat_x
        type: f4be
        doc: 'Attitude quaternion x'
      - id: quat_y
        type: f4be
        doc: 'Attitude quaternion y'
      - id: quat_z
        type: f4be
        doc: 'Attitude quaternion z'
      - id: quat_w
        type: f4be
        doc: 'Attitude quaternion w'

  body_id130:
    seq:
      - id: adcs_mode
        type: u1
        doc: 'ADCS mode'
      - id: adcs_mode_trans
        type: u1
        doc: 'ADCS mode transition state (0=done, 1=in transition)'
      - id: prev_adcs_mode
        type: u1
        doc: 'Previous ADCS mode'
      - id: tdsp_id
        type: u2be
        doc: 'TDSP ID'
      - id: adcs_reboot_count
        type: u1
        doc: 'ADCS restart count'
      - id: sunsensor_power
        type: u1
        doc: 'Sun sensor power state'
      - id: sens1_power
        type: u1
        doc: 'SENS1 power state (0=OFF, 1=ON)'
      - id: sens2_power
        type: u1
        doc: 'SENS2 power state (0=OFF, 1=ON)'
      - id: mtq_power
        type: u1
        doc: 'MTQ power state (0=OFF, 1=ON)'
      - id: adcs_time_jd
        type: f8be
        doc: 'ADCS internal time (Julian date)'
      - id: sens_current_ma
        type: f4be
        doc: 'Sensor line current [mA]'
      - id: sens_voltage_v
        type: f4be
        doc: 'Sensor line voltage [V]'
      - id: mtq_current_ma
        type: f4be
        doc: 'MTQ current [mA]'
      - id: mtq_voltage_v
        type: f4be
        doc: 'MTQ voltage [V]'
      - id: sens1_temp_c
        type: f4be
        doc: '9-axis sensor temperature (SENS1) [°C]'
      - id: sens2_temp_c
        type: f4be
        doc: '9-axis sensor temperature (SENS2) [°C]'
      - id: sunsensor_illum_x
        type: u1
        doc: 'Sun sensor light level X [%]'
      - id: sunsensor_illum_y
        type: u1
        doc: 'Sun sensor light level Y [%]'
      - id: sunsensor_illum_z
        type: u1
        doc: 'Sun sensor light level Z [%]'
      - id: valid_mag_sensor
        type: u1
        doc: 'Active magnetic sensor (0=HGAS1, 1=HGAS2)'
      - id: valid_gyro_sensor
        type: u1
        doc: 'Active 9-axis sensor (0=GYRO1, 1=GYRO2)'
      - id: sunsensor_x_alpha
        type: s1
        doc: 'Sun sensor X alpha angle [deg]'
      - id: sunsensor_x_beta
        type: s1
        doc: 'Sun sensor X beta angle [deg]'
      - id: sunsensor_y_alpha
        type: s1
        doc: 'Sun sensor Y alpha angle [deg]'
      - id: sunsensor_y_beta
        type: s1
        doc: 'Sun sensor Y beta angle [deg]'
      - id: sunsensor_z_alpha
        type: s1
        doc: 'Sun sensor Z alpha angle [deg]'
      - id: sunsensor_z_beta
        type: s1
        doc: 'Sun sensor Z beta angle [deg]'
      - id: gyro_x_est
        type: f4be
        doc: 'Angular velocity estimate X axis [rad/s]'
      - id: gyro_y_est
        type: f4be
        doc: 'Angular velocity estimate Y axis [rad/s]'
      - id: gyro_z_est
        type: f4be
        doc: 'Angular velocity estimate Z axis [rad/s]'
      - id: gyro_x_obs
        type: f4be
        doc: 'Angular velocity measured X axis [rad/s]'
      - id: gyro_y_obs
        type: f4be
        doc: 'Angular velocity measured Y axis [rad/s]'
      - id: gyro_z_obs
        type: f4be
        doc: 'Angular velocity measured Z axis [rad/s]'
      - id: mag_x_est
        type: f4be
        doc: 'Magnetic flux density estimate X axis [nT]'
      - id: mag_y_est
        type: f4be
        doc: 'Magnetic flux density estimate Y axis [nT]'
      - id: mag_z_est
        type: f4be
        doc: 'Magnetic flux density estimate Z axis [nT]'
      - id: mag_x_obs
        type: f4be
        doc: 'Magnetic flux density measured X axis [nT]'
      - id: mag_y_obs
        type: f4be
        doc: 'Magnetic flux density measured Y axis [nT]'
      - id: mag_z_obs
        type: f4be
        doc: 'Magnetic flux density measured Z axis [nT]'
      - id: att_prop_time
        type: u4be
        doc: 'Attitude propagation time'
      - id: quat_x
        type: f4be
        doc: 'Attitude quaternion x'
      - id: quat_y
        type: f4be
        doc: 'Attitude quaternion y'
      - id: quat_z
        type: f4be
        doc: 'Attitude quaternion z'
      - id: quat_w
        type: f4be
        doc: 'Attitude quaternion w'
      - id: sun_dir_x
        type: f4be
        doc: 'Sun direction, body frame X component'
      - id: sun_dir_y
        type: f4be
        doc: 'Sun direction, body frame Y component'
      - id: sun_dir_z
        type: f4be
        doc: 'Sun direction, body frame Z component'
      - id: pos_x
        type: f8be
        doc: 'Satellite position (ECEF) X component [m]'
      - id: pos_y
        type: f8be
        doc: 'Satellite position (ECEF) Y component [m]'
      - id: pos_z
        type: f8be
        doc: 'Satellite position (ECEF) Z component [m]'
      - id: vel_x
        type: f8be
        doc: 'Satellite velocity (ECEF) X component [m/s]'
      - id: vel_y
        type: f8be
        doc: 'Satellite velocity (ECEF) Y component [m/s]'
      - id: vel_z
        type: f8be
        doc: 'Satellite velocity (ECEF) Z component [m/s]'
      - id: rmm_x
        type: f4be
        doc: 'Residual magnetism estimate X axis [Am^2]'
      - id: rmm_y
        type: f4be
        doc: 'Residual magnetism estimate Y axis [Am^2]'
      - id: rmm_z
        type: f4be
        doc: 'Residual magnetism estimate Z axis [Am^2]'

  body_id66:
    seq:
      - id: now_throttled
        type: u1
        doc: 'Current: Throttling detected'
      - id: now_undervoltage
        type: u1
        doc: 'Current: Under-voltage detected'
      - id: now_freq_capped
        type: u1
        doc: 'Current: Frequency cap detected'
      - id: now_temp_limited
        type: u1
        doc: 'Current: Temperature limit detected'
      - id: hist_throttled
        type: u1
        doc: 'History: Throttling seen since boot'
      - id: hist_undervoltage
        type: u1
        doc: 'History: Under-voltage seen since boot'
      - id: hist_freq_capped
        type: u1
        doc: 'History: Frequency cap seen since boot'
      - id: hist_temp_limited
        type: u1
        doc: 'History: Temperature limit seen since boot'

  body_id2:
    seq:
      - id: cmd_times
        type: u4be
        repeat: expr
        repeat-expr: 48
        doc: 'Scheduled command execution time (UNIX s, 0 = unused)'

  body_id4:
    seq:
      - id: block_id
        type: u1
        doc: 'Selected FRAM block command ID'
      - id: block_enabled
        type: u1
        doc: 'Selected block command enabled'
      - id: commands
        type: cmd_entry
        repeat: expr
        repeat-expr: 14

  cmd_entry:
    seq:
      - id: dest
        type: u1
        doc: 'Command destination (1=RasPi, 4=OBC, 5=ADCS)'
      - id: id
        type: u1
        doc: 'Command ID'
      - id: rel_time
        type: u4be
        doc: 'Time relative to block command start [s]'

  body_id5:
    seq:
      - id: block_id
        type: u1
        doc: 'FRAM block command ID containing the command'
      - id: cmd_pos
        type: u1
        doc: 'Command position in the block'
      - id: cmd_params
        type: base64
        size: 128
        doc: 'Command parameters (layout depends on the command)'

  body_id7:
    seq:
      - id: packet_no
        type: u1
        doc: 'Packet number'
      - id: total_packets
        type: u1
        doc: 'Total packets'
      - id: samples
        type: sample_id7
        repeat: expr
        repeat-expr: 12
      - id: padding
        size: 7
        doc: 'Zero padding'

  sample_id7:
    seq:
      - id: time_ms
        type: u2be
        doc: 'Time since fuse start [ms]'
      - id: fuse_current_raw
        type: u1
        doc: 'Fuse system current (raw)'
      - id: fuse_voltage_raw
        type: u1
        doc: 'Fuse system voltage (raw)'
      - id: gyro_x
        type: f4be
        doc: 'Angular rate X [deg/s]'
      - id: gyro_y
        type: f4be
        doc: 'Angular rate Y [deg/s]'
      - id: gyro_z
        type: f4be
        doc: 'Angular rate Z [deg/s]'
    instances:
      fuse_current:
        value: fuse_current_raw * 11.718
        doc: 'Fuse system current [mA]'
      fuse_voltage:
        value: fuse_voltage_raw * 0.0625
        doc: 'Fuse system voltage [V]'

  body_id8:
    seq:
      - id: packet_no
        type: u1
        doc: 'Packet number'
      - id: total_packets
        type: u1
        doc: 'Total packets'
      - id: fuse_current_raw
        type: u1
        doc: 'Fuse system current (first 10 packets only) [mA] (raw)'
      - id: fuse_voltage_raw
        type: u1
        doc: 'Fuse system voltage (first 10 packets only) [V] (raw)'
      - id: samples
        type: sample_id8
        repeat: expr
        repeat-expr: 14
      - id: padding
        size: 1
        doc: 'Zero padding'
    instances:
      fuse_current:
        value: fuse_current_raw * 4.0566
        doc: 'Fuse system current (first 10 packets only) [mA]'
      fuse_voltage:
        value: fuse_voltage_raw * 1.8918
        doc: 'Fuse system voltage (first 10 packets only) [V]'

  sample_id8:
    seq:
      - id: time_ms
        type: u2be
        doc: 'Time since fuse start [ms]'
      - id: acc_x
        type: f4be
        doc: 'Acceleration X [m/s^2]'
      - id: acc_y
        type: f4be
        doc: 'Acceleration Y [m/s^2]'
      - id: acc_z
        type: f4be
        doc: 'Acceleration Z [m/s^2]'

  body_id9:
    seq:
      - id: packet_no
        type: u1
        doc: 'Packet number'
      - id: total_packets
        type: u1
        doc: 'Total packets'
      - id: deploy_data
        type: base64
        size: 195
        doc: 'Deployment data, raw (the specification''s record layout is inconsistent, so it is not split)'
      - id: padding
        size: 4
        doc: 'Zero padding'

  body_id10:
    seq:
      - id: packet_no
        type: u1
        doc: 'Packet number'
      - id: total_packets
        type: u1
        doc: 'Total packets'
      - id: samples
        type: sample_id10
        repeat: expr
        repeat-expr: 49
      - id: padding
        size: 3
        doc: 'Zero padding'

  sample_id10:
    seq:
      - id: current_raw
        type: u2be
        doc: 'Thin-film solar cell current (raw)'
      - id: voltage_raw
        type: u2be
        doc: 'Thin-film solar cell voltage (raw)'
    instances:
      current:
        value: current_raw * 0.10415 + (-0.5014)
        doc: 'Thin-film solar cell current [mA]'
      voltage:
        value: voltage_raw * 0.01448
        doc: 'Thin-film solar cell voltage [V]'

  body_id67:
    seq:
      - id: file_list
        type: base64
        size: _io.size - _io.pos - 2
        doc: 'File names of the captured images and videos (ASCII codes)'

  body_id68:
    seq:
      - id: packet_no
        type: u1
        doc: 'Packet number'
      - id: total_packets
        type: u1
        doc: 'Total packets'
      - id: data
        type: base64
        size: 190
        doc: 'Image/video data block'

  body_unknown:
    seq:
      - id: data
        type: base64
        size: _io.size - _io.pos - 2
        doc: 'Body of a telemetry ID not defined here'

  base64:
    seq:
      - id: b64encstring
        process: satnogsdecoders.process.b64encode
        type: base64string
        size-eos: true

  base64string:
    seq:
      - id: data_b64_encoded
        type: str
        encoding: ASCII
        size-eos: true
