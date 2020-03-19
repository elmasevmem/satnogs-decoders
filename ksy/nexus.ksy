---
meta:
  id: nexus
  endian: be
doc-ref: 'http://sat.aero.cst.nihon-u.ac.jp/nexus/download/NEXUS_FM_telemetry_format_e.pdf'
doc: |
  :field dest_callsign: ax25_frame.ax25_header.dest_callsign_raw.callsign_ror.callsign
  :field src_callsign: ax25_frame.ax25_header.src_callsign_raw.callsign_ror.callsign
  :field src_ssid: ax25_frame.ax25_header.src_ssid_raw.ssid
  :field dest_ssid: ax25_frame.ax25_header.dest_ssid_raw.ssid
  :field rpt_callsign: ax25_frame.ax25_header.repeater.rpt_instance[0].rpt_callsign_raw.callsign_ror.callsign
  :field ctl: ax25_frame.ax25_header.ctl
  :field pid: ax25_frame.payload.pid
  :field identification_number: ax25_frame.payload.info.identification_number
  :field packet_number: ax25_frame.payload.info.packet_number
  :field applink_number: ax25_frame.payload.info.applink_number
  :field satellite_time: ax25_frame.payload.info.content.hk.satellite_time
  :field satellite_time_1: ax25_frame.payload.info.content.hk[0].satellite_time
  :field satellite_time_2: ax25_frame.payload.info.content.hk[1].satellite_time
  :field satellite_time_3: ax25_frame.payload.info.content.hk[2].satellite_time
  :field switch_information_mask: ax25_frame.payload.info.content.hk.switch_information_mask
  :field switch_information_mask_1: ax25_frame.payload.info.content.hk[0].switch_information_mask
  :field switch_information_mask_2: ax25_frame.payload.info.content.hk[1].switch_information_mask
  :field switch_information_mask_3: ax25_frame.payload.info.content.hk[2].switch_information_mask
  :field fmr_reset: ax25_frame.payload.info.content.hk.fmr_reset
  :field fmr_reset_1 ax25_frame.payload.info.content.hk[0].fmr_reset
  :field fmr_reset_2: ax25_frame.payload.info.content.hk[1].fmr_reset
  :field fmr_reset_3: ax25_frame.payload.info.content.hk[2].fmr_reset
  :field cdh_reset: ax25_frame.payload.info.content.hk.cdh_reset
  :field cdh_reset_1: ax25_frame.payload.info.content.hk[0].cdh_reset
  :field cdh_reset_2: ax25_frame.payload.info.content.hk[1].cdh_reset
  :field cdh_reset_3: ax25_frame.payload.info.content.hk[2].cdh_reset
  :field cw_reset: ax25_frame.payload.info.content.hk.cw_reset
  :field cw_reset_1: ax25_frame.payload.info.content.hk[0].cw_reset
  :field cw_reset_2: ax25_frame.payload.info.content.hk[1].cw_reset
  :field cw_reset_3: ax25_frame.payload.info.content.hk[2].cw_reset
  :field eps_reset: ax25_frame.payload.info.content.hk.eps_reset
  :field eps_reset_1: ax25_frame.payload.info.content.hk[0].eps_reset
  :field eps_reset_2: ax25_frame.payload.info.content.hk[1].eps_reset
  :field eps_reset_3: ax25_frame.payload.info.content.hk[2].eps_reset
  :field sg_reset: ax25_frame.payload.info.content.hk.sg_reset
  :field sg_reset_1: ax25_frame.payload.info.content.hk[0].sg_reset
  :field sg_reset_2: ax25_frame.payload.info.content.hk[1].sg_reset
  :field sg_reset_3: ax25_frame.payload.info.content.hk[2].sg_reset
  :field battery_voltage: ax25_frame.payload.info.content.hk.battery_voltage
  :field battery_voltage_1: ax25_frame.payload.info.content.hk[0].battery_voltage
  :field battery_voltage_2: ax25_frame.payload.info.content.hk[1].battery_voltage
  :field battery_voltage_3: ax25_frame.payload.info.content.hk[2].battery_voltage
  :field battery_current: ax25_frame.payload.info.content.hk.battery_current
  :field battery_current_1: ax25_frame.payload.info.content.hk[0].battery_current
  :field battery_current_2: ax25_frame.payload.info.content.hk[1].battery_current
  :field battery_current_3: ax25_frame.payload.info.content.hk[2].battery_current
  :field current1: ax25_frame.payload.info.content.hk.current1
  :field current1_1: ax25_frame.payload.info.content.hk[0].current1
  :field current1_2: ax25_frame.payload.info.content.hk[1].current1
  :field current1_3: ax25_frame.payload.info.content.hk[2].current1
  :field current2: ax25_frame.payload.info.content.hk.current2
  :field current2_1: ax25_frame.payload.info.content.hk[0].current2
  :field current2_2: ax25_frame.payload.info.content.hk[1].current2
  :field current2_3: ax25_frame.payload.info.content.hk[2].current2
  :field current3: ax25_frame.payload.info.content.hk.current3
  :field current3_1: ax25_frame.payload.info.content.hk[0].current3
  :field current3_2: ax25_frame.payload.info.content.hk[1].current3
  :field current3_3: ax25_frame.payload.info.content.hk[2].current3
  :field current4: ax25_frame.payload.info.content.hk.current4
  :field current4_1: ax25_frame.payload.info.content.hk[0].current4
  :field current4_2: ax25_frame.payload.info.content.hk[1].current4
  :field current4_3: ax25_frame.payload.info.content.hk[2].current4
  :field current5: ax25_frame.payload.info.content.hk.current5
  :field current5_1: ax25_frame.payload.info.content.hk[0].current5
  :field current5_2: ax25_frame.payload.info.content.hk[1].current5
  :field current5_3: ax25_frame.payload.info.content.hk[2].current5
  :field current6: ax25_frame.payload.info.content.hk.current6
  :field current6_1: ax25_frame.payload.info.content.hk[0].current6
  :field current6_2: ax25_frame.payload.info.content.hk[1].current6
  :field current6_3: ax25_frame.payload.info.content.hk[2].current6
  :field battery_temperature_1: ax25_frame.payload.info.content.hk.battery_temperature_1
  :field battery_temperature_1_1: ax25_frame.payload.info.content.hk[0].battery_temperature_1
  :field battery_temperature_1_2: ax25_frame.payload.info.content.hk[1].battery_temperature_1
  :field battery_temperature_1_3: ax25_frame.payload.info.content.hk[2].battery_temperature_1
  :field battery_temperature_2: ax25_frame.payload.info.content.hk.battery_temperature_2
  :field battery_temperature_2_1: ax25_frame.payload.info.content.hk[0].battery_temperature_2
  :field battery_temperature_2_2: ax25_frame.payload.info.content.hk[1].battery_temperature_2
  :field battery_temperature_2_3: ax25_frame.payload.info.content.hk[2].battery_temperature_2
  :field temperature_5v_regulator_1: ax25_frame.payload.info.content.hk.temperature_5v_regulator_1
  :field temperature_5v_regulator_1_1: ax25_frame.payload.info.content.hk[0].temperature_5v_regulator_1
  :field temperature_5v_regulator_1_2: ax25_frame.payload.info.content.hk[1].temperature_5v_regulator_1
  :field temperature_5v_regulator_1_3: ax25_frame.payload.info.content.hk[2].temperature_5v_regulator_1
  :field temperature_5v_regulator_2: ax25_frame.payload.info.content.hk.temperature_5v_regulator_2
  :field temperature_5v_regulator_2_1: ax25_frame.payload.info.content.hk[0].temperature_5v_regulator_2
  :field temperature_5v_regulator_2_2: ax25_frame.payload.info.content.hk[1].temperature_5v_regulator_2
  :field temperature_5v_regulator_2_3: ax25_frame.payload.info.content.hk[2].temperature_5v_regulator_2
  :field temperature_3_5v_regulator: ax25_frame.payload.info.content.hk.temperature_3_5v_regulator
  :field temperature_3_5v_regulator_1: ax25_frame.payload.info.content.hk[0].temperature_3_5v_regulator
  :field temperature_3_5v_regulator_2: ax25_frame.payload.info.content.hk[1].temperature_3_5v_regulator
  :field temperature_3_5v_regulator_3: ax25_frame.payload.info.content.hk[2].temperature_3_5v_regulator
  :field power_amp_temperature: ax25_frame.payload.info.content.hk.power_amp_temperature
  :field power_amp_temperature_1: ax25_frame.payload.info.content.hk[0].power_amp_temperature
  :field power_amp_temperature_2: ax25_frame.payload.info.content.hk[1].power_amp_temperature
  :field power_amp_temperature_3: ax25_frame.payload.info.content.hk[2].power_amp_temperature
  :field qpsk_tx_temperature: ax25_frame.payload.info.content.hk.qpsk_tx_temperature
  :field qpsk_tx_temperature_1: ax25_frame.payload.info.content.hk[0].qpsk_tx_temperature
  :field qpsk_tx_temperature_2: ax25_frame.payload.info.content.hk[1].qpsk_tx_temperature
  :field qpsk_tx_temperature_3: ax25_frame.payload.info.content.hk[2].qpsk_tx_temperature
  :field fsk_tx_temperature: ax25_frame.payload.info.content.hk.fsk_tx_temperature
  :field fsk_tx_temperature_1: ax25_frame.payload.info.content.hk[0].fsk_tx_temperature
  :field fsk_tx_temperature_2: ax25_frame.payload.info.content.hk[1].fsk_tx_temperature
  :field fsk_tx_temperature_3: ax25_frame.payload.info.content.hk[2].fsk_tx_temperature
  :field pos_x_solar_panel_temperature: ax25_frame.payload.info.content.hk.pos_x_solar_panel_temperature
  :field pos_x_solar_panel_temperature_1: ax25_frame.payload.info.content.hk[0].pos_x_solar_panel_temperature
  :field pos_x_solar_panel_temperature_2: ax25_frame.payload.info.content.hk[1].pos_x_solar_panel_temperature
  :field pos_x_solar_panel_temperature_3: ax25_frame.payload.info.content.hk[2].pos_x_solar_panel_temperature
  :field pos_y_solar_panel_temperature: ax25_frame.payload.info.content.hk.pos_y_solar_panel_temperature
  :field pos_y_solar_panel_temperature_1: ax25_frame.payload.info.content.hk[0].pos_y_solar_panel_temperature
  :field pos_y_solar_panel_temperature_2: ax25_frame.payload.info.content.hk[1].pos_y_solar_panel_temperature
  :field pos_y_solar_panel_temperature_3: ax25_frame.payload.info.content.hk[2].pos_y_solar_panel_temperature
  :field pos_z_solar_panel_temperature: ax25_frame.payload.info.content.hk.pos_z_solar_panel_temperature
  :field pos_z_solar_panel_temperature_1: ax25_frame.payload.info.content.hk[0].pos_z_solar_panel_temperature
  :field pos_z_solar_panel_temperature_2: ax25_frame.payload.info.content.hk[1].pos_z_solar_panel_temperature
  :field pos_z_solar_panel_temperature_3: ax25_frame.payload.info.content.hk[2].pos_z_solar_panel_temperature
  :field neg_x_solar_panel_temperature: ax25_frame.payload.info.content.hk.neg_x_solar_panel_temperature
  :field neg_x_solar_panel_temperature_1: ax25_frame.payload.info.content.hk[0].neg_x_solar_panel_temperature
  :field neg_x_solar_panel_temperature_2: ax25_frame.payload.info.content.hk[1].neg_x_solar_panel_temperature
  :field neg_x_solar_panel_temperature_3: ax25_frame.payload.info.content.hk[2].neg_x_solar_panel_temperature
  :field neg_y_solar_panel_temperature: ax25_frame.payload.info.content.hk.neg_y_solar_panel_temperature
  :field neg_y_solar_panel_temperature_1: ax25_frame.payload.info.content.hk[0].neg_y_solar_panel_temperature
  :field neg_y_solar_panel_temperature_2: ax25_frame.payload.info.content.hk[1].neg_y_solar_panel_temperature
  :field neg_y_solar_panel_temperature_3: ax25_frame.payload.info.content.hk[2].neg_y_solar_panel_temperature
  :field neg_z_solar_panel_temperature: ax25_frame.payload.info.content.hk.neg_z_solar_panel_temperature
  :field neg_z_solar_panel_temperature_1: ax25_frame.payload.info.content.hk[0].neg_z_solar_panel_temperature
  :field neg_z_solar_panel_temperature_2: ax25_frame.payload.info.content.hk[1].neg_z_solar_panel_temperature
  :field neg_z_solar_panel_temperature_3: ax25_frame.payload.info.content.hk[2].neg_z_solar_panel_temperature
  :field bus_tx_temperature: ax25_frame.payload.info.content.hk.bus_tx_temperature
  :field bus_tx_temperature_1: ax25_frame.payload.info.content.hk[0].bus_tx_temperature
  :field bus_tx_temperature_2: ax25_frame.payload.info.content.hk[1].bus_tx_temperature
  :field bus_tx_temperature_3: ax25_frame.payload.info.content.hk[2].bus_tx_temperature
  :field bus_rx_temperature: ax25_frame.payload.info.content.hk.bus_rx_temperature
  :field bus_rx_temperature_1: ax25_frame.payload.info.content.hk[0].bus_rx_temperature
  :field bus_rx_temperature_2: ax25_frame.payload.info.content.hk[1].bus_rx_temperature
  :field bus_rx_temperature_3: ax25_frame.payload.info.content.hk[2].bus_rx_temperature
  :field x_gyro_temperature: ax25_frame.payload.info.content.hk.x_gyro_temperature
  :field x_gyro_temperature_1: ax25_frame.payload.info.content.hk[0].x_gyro_temperature
  :field x_gyro_temperature_2: ax25_frame.payload.info.content.hk[1].x_gyro_temperature
  :field x_gyro_temperature_3: ax25_frame.payload.info.content.hk[2].x_gyro_temperature
  :field y_gyro_temperature: ax25_frame.payload.info.content.hk.y_gyro_temperature
  :field y_gyro_temperature_1: ax25_frame.payload.info.content.hk[0].y_gyro_temperature
  :field y_gyro_temperature_2: ax25_frame.payload.info.content.hk[1].y_gyro_temperature
  :field y_gyro_temperature_3: ax25_frame.payload.info.content.hk[2].y_gyro_temperature
  :field z_gyro_temperature: ax25_frame.payload.info.content.hk.z_gyro_temperature
  :field z_gyro_temperature_1: ax25_frame.payload.info.content.hk[0].z_gyro_temperature
  :field z_gyro_temperature_2: ax25_frame.payload.info.content.hk[1].z_gyro_temperature
  :field z_gyro_temperature_3: ax25_frame.payload.info.content.hk[2].z_gyro_temperature
  :field x_gyro_data: ax25_frame.payload.info.content.hk.x_gyro_data
  :field x_gyro_data_1: ax25_frame.payload.info.content.hk[0].x_gyro_data
  :field x_gyro_data_2: ax25_frame.payload.info.content.hk[1].x_gyro_data
  :field x_gyro_data_3: ax25_frame.payload.info.content.hk[2].x_gyro_data
  :field y_gyro_data: ax25_frame.payload.info.content.hk.y_gyro_data
  :field y_gyro_data_1: ax25_frame.payload.info.content.hk[0].y_gyro_data
  :field y_gyro_data_2: ax25_frame.payload.info.content.hk[1].y_gyro_data
  :field y_gyro_data_3: ax25_frame.payload.info.content.hk[2].y_gyro_data
  :field z_gyro_data: ax25_frame.payload.info.content.hk.z_gyro_data
  :field z_gyro_data_1: ax25_frame.payload.info.content.hk[0].z_gyro_data
  :field z_gyro_data_2: ax25_frame.payload.info.content.hk[1].z_gyro_data
  :field z_gyro_data_3: ax25_frame.payload.info.content.hk[2].z_gyro_data
  :field x_magnet_data: ax25_frame.payload.info.content.hk.x_magnet_data
  :field x_magnet_data_1: ax25_frame.payload.info.content.hk[0].x_magnet_data
  :field x_magnet_data_2: ax25_frame.payload.info.content.hk[1].x_magnet_data
  :field x_magnet_data_3: ax25_frame.payload.info.content.hk[2].x_magnet_data
  :field y_magnet_data: ax25_frame.payload.info.content.hk.y_magnet_data
  :field y_magnet_data_1: ax25_frame.payload.info.content.hk[0].y_magnet_data
  :field y_magnet_data_2: ax25_frame.payload.info.content.hk[1].y_magnet_data
  :field y_magnet_data_3: ax25_frame.payload.info.content.hk[2].y_magnet_data
  :field z_magnet_data: ax25_frame.payload.info.content.hk.z_magnet_data
  :field z_magnet_data_1: ax25_frame.payload.info.content.hk[0].z_magnet_data
  :field z_magnet_data_2: ax25_frame.payload.info.content.hk[1].z_magnet_data
  :field z_magnet_data_3: ax25_frame.payload.info.content.hk[2].z_magnet_data
  :field forced_execution_switch_position: ax25_frame.payload.info.content.hk.forced_execution_switch_position
  :field forced_execution_switch_position_1: ax25_frame.payload.info.content.hk[0].forced_execution_switch_position
  :field forced_execution_switch_position_2: ax25_frame.payload.info.content.hk[1].forced_execution_switch_position
  :field forced_execution_switch_position_3: ax25_frame.payload.info.content.hk[2].forced_execution_switch_position
  :field heater_switch_position: ax25_frame.payload.info.content.hk.heater_switch_position
  :field heater_switch_position_1: ax25_frame.payload.info.content.hk[0].heater_switch_position
  :field heater_switch_position_2: ax25_frame.payload.info.content.hk[1].heater_switch_position
  :field heater_switch_position_3: ax25_frame.payload.info.content.hk[2].heater_switch_position
  :field regulator_3_5_v_switch_position: ax25_frame.payload.info.content.hk.regulator_3_5_v_switch_position
  :field regulator_3_5_v_switch_position_1: ax25_frame.payload.info.content.hk[0].regulator_3_5_v_switch_position
  :field regulator_3_5_v_switch_position_2: ax25_frame.payload.info.content.hk[1].regulator_3_5_v_switch_position
  :field regulator_3_5_v_switch_position_3: ax25_frame.payload.info.content.hk[2].regulator_3_5_v_switch_position
  :field cdh_switch_position: ax25_frame.payload.info.content.hk.cdh_switch_position
  :field cdh_switch_position_1: ax25_frame.payload.info.content.hk[0].cdh_switch_position
  :field cdh_switch_position_2: ax25_frame.payload.info.content.hk[1].cdh_switch_position
  :field cdh_switch_position_3: ax25_frame.payload.info.content.hk[2].cdh_switch_position
  :field cam_switch_position: ax25_frame.payload.info.content.hk.cam_switch_position
  :field cam_switch_position_1: ax25_frame.payload.info.content.hk[0].cam_switch_position
  :field cam_switch_position_2: ax25_frame.payload.info.content.hk[1].cam_switch_position
  :field cam_switch_position_3: ax25_frame.payload.info.content.hk[2].cam_switch_position
  :field qpsk_switch_position: ax25_frame.payload.info.content.hk.qpsk_switch_position
  :field qpsk_switch_position_1: ax25_frame.payload.info.content.hk[0].qpsk_switch_position
  :field qpsk_switch_position_2: ax25_frame.payload.info.content.hk[1].qpsk_switch_position
  :field qpsk_switch_position_3: ax25_frame.payload.info.content.hk[2].qpsk_switch_position
  :field fsk_switch_position: ax25_frame.payload.info.content.hk.fsk_switch_position
  :field fsk_switch_position_1: ax25_frame.payload.info.content.hk[0].fsk_switch_position
  :field fsk_switch_position_2: ax25_frame.payload.info.content.hk[1].fsk_switch_position
  :field fsk_switch_position_3: ax25_frame.payload.info.content.hk[2].fsk_switch_position
  :field tpr_switch_position: ax25_frame.payload.info.content.hk.tpr_switch_position
  :field tpr_switch_position_1: ax25_frame.payload.info.content.hk[0].tpr_switch_position
  :field tpr_switch_position_2: ax25_frame.payload.info.content.hk[1].tpr_switch_position
  :field tpr_switch_position_3: ax25_frame.payload.info.content.hk[2].tpr_switch_position
  :field satellite_time: ax25_frame.payload.info.content.fi.satellite_time
  :field field_intensity_data: ax25_frame.payload.info.content.fi.field_intensity_data
  :field sector_number_1: ax25_frame.payload.info.content.rom_sector_status[0].sector_number
  :field sector_number_2: ax25_frame.payload.info.content.rom_sector_status[1].sector_number
  :field sector_number_3: ax25_frame.payload.info.content.rom_sector_status[2].sector_number
  :field sector_number_4: ax25_frame.payload.info.content.rom_sector_status[3].sector_number
  :field sector_number_5: ax25_frame.payload.info.content.rom_sector_status[4].sector_number
  :field sector_number_6: ax25_frame.payload.info.content.rom_sector_status[5].sector_number
  :field sector_number_7: ax25_frame.payload.info.content.rom_sector_status[6].sector_number
  :field sector_number_8: ax25_frame.payload.info.content.rom_sector_status[7].sector_number
  :field sector_number_9: ax25_frame.payload.info.content.rom_sector_status[8].sector_number
  :field sector_number_10: ax25_frame.payload.info.content.rom_sector_status[9].sector_number
  :field shooting_time_1: ax25_frame.payload.info.content.rom_sector_status[0].shooting_time
  :field shooting_time_2: ax25_frame.payload.info.content.rom_sector_status[1].shooting_time
  :field shooting_time_3: ax25_frame.payload.info.content.rom_sector_status[2].shooting_time
  :field shooting_time_4: ax25_frame.payload.info.content.rom_sector_status[3].shooting_time
  :field shooting_time_5: ax25_frame.payload.info.content.rom_sector_status[4].shooting_time
  :field shooting_time_6: ax25_frame.payload.info.content.rom_sector_status[5].shooting_time
  :field shooting_time_7: ax25_frame.payload.info.content.rom_sector_status[6].shooting_time
  :field shooting_time_8: ax25_frame.payload.info.content.rom_sector_status[7].shooting_time
  :field shooting_time_9: ax25_frame.payload.info.content.rom_sector_status[8].shooting_time
  :field shooting_time_10: ax25_frame.payload.info.content.rom_sector_status[9].shooting_time
  :field image_format_1: ax25_frame.payload.info.content.rom_sector_status[0].image_format
  :field image_format_2: ax25_frame.payload.info.content.rom_sector_status[1].image_format
  :field image_format_3: ax25_frame.payload.info.content.rom_sector_status[2].image_format
  :field image_format_4: ax25_frame.payload.info.content.rom_sector_status[3].image_format
  :field image_format_5: ax25_frame.payload.info.content.rom_sector_status[4].image_format
  :field image_format_6: ax25_frame.payload.info.content.rom_sector_status[5].image_format
  :field image_format_7: ax25_frame.payload.info.content.rom_sector_status[6].image_format
  :field image_format_8: ax25_frame.payload.info.content.rom_sector_status[7].image_format
  :field image_format_9: ax25_frame.payload.info.content.rom_sector_status[8].image_format
  :field image_format_10: ax25_frame.payload.info.content.rom_sector_status[9].image_format
  :field continuous_shooting_num_1: ax25_frame.payload.info.content.rom_sector_status[0].continuous_shooting_num
  :field continuous_shooting_num_2: ax25_frame.payload.info.content.rom_sector_status[1].continuous_shooting_num
  :field continuous_shooting_num_3: ax25_frame.payload.info.content.rom_sector_status[2].continuous_shooting_num
  :field continuous_shooting_num_4: ax25_frame.payload.info.content.rom_sector_status[3].continuous_shooting_num
  :field continuous_shooting_num_5: ax25_frame.payload.info.content.rom_sector_status[4].continuous_shooting_num
  :field continuous_shooting_num_6: ax25_frame.payload.info.content.rom_sector_status[5].continuous_shooting_num
  :field continuous_shooting_num_7: ax25_frame.payload.info.content.rom_sector_status[6].continuous_shooting_num
  :field continuous_shooting_num_8: ax25_frame.payload.info.content.rom_sector_status[7].continuous_shooting_num
  :field continuous_shooting_num_9: ax25_frame.payload.info.content.rom_sector_status[8].continuous_shooting_num
  :field continuous_shooting_num_10: ax25_frame.payload.info.content.rom_sector_status[9].continuous_shooting_num
  :field data_size: ax25_frame_1.payload.info.content.rom_sector_status[0].data_size
  :field data_size: ax25_frame_2.payload.info.content.rom_sector_status[1].data_size
  :field data_size: ax25_frame_3.payload.info.content.rom_sector_status[2].data_size
  :field data_size: ax25_frame_4.payload.info.content.rom_sector_status[3].data_size
  :field data_size: ax25_frame_5.payload.info.content.rom_sector_status[4].data_size
  :field data_size: ax25_frame_6.payload.info.content.rom_sector_status[5].data_size
  :field data_size: ax25_frame_7.payload.info.content.rom_sector_status[6].data_size
  :field data_size: ax25_frame_8.payload.info.content.rom_sector_status[7].data_size
  :field data_size: ax25_frame_9.payload.info.content.rom_sector_status[8].data_size
  :field data_size: ax25_frame_10.payload.info.content.rom_sector_status[9].data_size
  :field storage_start_address_1: ax25_frame.payload.info.content.rom_sector_status[0].storage_start_address
  :field storage_start_address_2: ax25_frame.payload.info.content.rom_sector_status[1].storage_start_address
  :field storage_start_address_3: ax25_frame.payload.info.content.rom_sector_status[2].storage_start_address
  :field storage_start_address_4: ax25_frame.payload.info.content.rom_sector_status[3].storage_start_address
  :field storage_start_address_5: ax25_frame.payload.info.content.rom_sector_status[4].storage_start_address
  :field storage_start_address_6: ax25_frame.payload.info.content.rom_sector_status[5].storage_start_address
  :field storage_start_address_7: ax25_frame.payload.info.content.rom_sector_status[6].storage_start_address
  :field storage_start_address_8: ax25_frame.payload.info.content.rom_sector_status[7].storage_start_address
  :field storage_start_address_9: ax25_frame.payload.info.content.rom_sector_status[8].storage_start_address
  :field storage_start_address_10: ax25_frame.payload.info.content.rom_sector_status[9].storage_start_address
  :field rom_number: ax25_frame.payload.info.content.rom_status.storage_start_address
  :field sector_info_mask: ax25_frame.payload.info.content.rom_status.sector_info_mask
  :field sector_0_data_presence: ax25_frame.payload.info.content.rom_status.sector_0_data_presence
  :field sector_1_data_presence: ax25_frame.payload.info.content.rom_status.sector_1_data_presence
  :field sector_2_data_presence: ax25_frame.payload.info.content.rom_status.sector_2_data_presence
  :field sector_3_data_presence: ax25_frame.payload.info.content.rom_status.sector_3_data_presence
  :field sector_4_data_presence: ax25_frame.payload.info.content.rom_status.sector_4_data_presence
  :field sector_5_data_presence: ax25_frame.payload.info.content.rom_status.sector_5_data_presence
  :field sector_6_data_presence: ax25_frame.payload.info.content.rom_status.sector_6_data_presence
  :field sector_7_data_presence: ax25_frame.payload.info.content.rom_status.sector_7_data_presence
  :field sector_8_data_presence: ax25_frame.payload.info.content.rom_status.sector_8_data_presence
  :field sector_9_data_presence: ax25_frame.payload.info.content.rom_status.sector_9_data_presence
  :field sector_10_data_presence: ax25_frame.payload.info.content.rom_status.sector_10_data_presence
  :field sector_11_data_presence: ax25_frame.payload.info.content.rom_status.sector_11_data_presence
  :field sector_12_data_presence: ax25_frame.payload.info.content.rom_status.sector_12_data_presence
  :field sector_13_data_presence: ax25_frame.payload.info.content.rom_status.sector_13_data_presence
  :field sector_14_data_presence: ax25_frame.payload.info.content.rom_status.sector_14_data_presence
  :field sector_15_data_presence: ax25_frame.payload.info.content.rom_status.sector_15_data_presence
  :field sector_16_data_presence: ax25_frame.payload.info.content.rom_status.sector_16_data_presence
  :field sector_17_data_presence: ax25_frame.payload.info.content.rom_status.sector_17_data_presence
  :field sector_18_data_presence: ax25_frame.payload.info.content.rom_status.sector_18_data_presence
  :field sector_19_data_presence: ax25_frame.payload.info.content.rom_status.sector_19_data_presence
  :field sector_20_data_presence: ax25_frame.payload.info.content.rom_status.sector_20_data_presence
  :field sector_21_data_presence: ax25_frame.payload.info.content.rom_status.sector_21_data_presence
  :field sector_22_data_presence: ax25_frame.payload.info.content.rom_status.sector_22_data_presence
  :field sector_23_data_presence: ax25_frame.payload.info.content.rom_status.sector_23_data_presence
  :field sector_24_data_presence: ax25_frame.payload.info.content.rom_status.sector_24_data_presence
  :field sector_25_data_presence: ax25_frame.payload.info.content.rom_status.sector_25_data_presence
  :field sector_26_data_presence: ax25_frame.payload.info.content.rom_status.sector_26_data_presence
  :field sector_27_data_presence: ax25_frame.payload.info.content.rom_status.sector_27_data_presence
  :field sector_28_data_presence: ax25_frame.payload.info.content.rom_status.sector_28_data_presence
  :field sector_29_data_presence: ax25_frame.payload.info.content.rom_status.sector_29_data_presence
  :field sector_30_data_presence: ax25_frame.payload.info.content.rom_status.sector_30_data_presence
  :field sector_31_data_presence: ax25_frame.payload.info.content.rom_status.sector_31_data_presence
  :field sector_32_data_presence: ax25_frame.payload.info.content.rom_status.sector_32_data_presence
  :field sector_33_data_presence: ax25_frame.payload.info.content.rom_status.sector_33_data_presence
  :field sector_34_data_presence: ax25_frame.payload.info.content.rom_status.sector_34_data_presence
  :field sector_35_data_presence: ax25_frame.payload.info.content.rom_status.sector_35_data_presence
  :field sector_36_data_presence: ax25_frame.payload.info.content.rom_status.sector_36_data_presence
  :field sector_37_data_presence: ax25_frame.payload.info.content.rom_status.sector_37_data_presence
  :field sector_38_data_presence: ax25_frame.payload.info.content.rom_status.sector_38_data_presence
  :field sector_39_data_presence: ax25_frame.payload.info.content.rom_status.sector_39_data_presence
  :field sector_40_data_presence: ax25_frame.payload.info.content.rom_status.sector_40_data_presence
  :field sector_41_data_presence: ax25_frame.payload.info.content.rom_status.sector_41_data_presence
  :field sector_42_data_presence: ax25_frame.payload.info.content.rom_status.sector_42_data_presence
  :field sector_43_data_presence: ax25_frame.payload.info.content.rom_status.sector_43_data_presence
  :field sector_44_data_presence: ax25_frame.payload.info.content.rom_status.sector_44_data_presence
  :field sector_45_data_presence: ax25_frame.payload.info.content.rom_status.sector_45_data_presence
  :field sector_46_data_presence: ax25_frame.payload.info.content.rom_status.sector_46_data_presence
  :field sector_47_data_presence: ax25_frame.payload.info.content.rom_status.sector_47_data_presence
  :field sector_48_data_presence: ax25_frame.payload.info.content.rom_status.sector_48_data_presence
  :field sector_49_data_presence: ax25_frame.payload.info.content.rom_status.sector_49_data_presence
  :field sector_50_data_presence: ax25_frame.payload.info.content.rom_status.sector_50_data_presence
  :field sector_51_data_presence: ax25_frame.payload.info.content.rom_status.sector_51_data_presence
  :field sector_52_data_presence: ax25_frame.payload.info.content.rom_status.sector_52_data_presence
  :field sector_53_data_presence: ax25_frame.payload.info.content.rom_status.sector_53_data_presence
  :field sector_54_data_presence: ax25_frame.payload.info.content.rom_status.sector_54_data_presence
  :field sector_55_data_presence: ax25_frame.payload.info.content.rom_status.sector_55_data_presence
  :field sector_56_data_presence: ax25_frame.payload.info.content.rom_status.sector_56_data_presence
  :field sector_57_data_presence: ax25_frame.payload.info.content.rom_status.sector_57_data_presence
  :field sector_58_data_presence: ax25_frame.payload.info.content.rom_status.sector_58_data_presence
  :field sector_59_data_presence: ax25_frame.payload.info.content.rom_status.sector_59_data_presence
  :field sector_60_data_presence: ax25_frame.payload.info.content.rom_status.sector_60_data_presence
  :field sector_61_data_presence: ax25_frame.payload.info.content.rom_status.sector_61_data_presence
  :field sector_62_data_presence: ax25_frame.payload.info.content.rom_status.sector_62_data_presence
  :field sector_63_data_presence: ax25_frame.payload.info.content.rom_status.sector_63_data_presence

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
  ui_frame:
    seq:
      - id: pid
        type: u1
      - id: info
        type:
          switch-on: '_parent.ax25_header.src_callsign_raw.callsign_ror.callsign'
          cases:
            '"JS1YAV"': nexus_frame
  nexus_frame:
    seq:
      - id: identification_number
        type: u1
      - id: packet_number
        type: b24
      - id: applink_number
        type: u1
      - id: content
        type:
          switch-on: identification_number
          cases:
            0xA0: hks
            0xA1: realtime_hk
            0xB0: fi
            0xC0: cam_feprom_status
            0xC1: image
  image:
    seq:
      - id: raw
        size-eos: true
  hk:
    seq:
      - id: satellite_time
        type: u4
      - id: switch_information_mask
        type: u1
      - id: fmr_reset
        type: u1
      - id: cdh_reset
        type: u1
      - id: cw_reset
        type: u1
      - id: eps_reset
        type: u1
      - id: sg_reset
        type: u1
      - id: battery_voltage
        type: s2
      - id: battery_current
        type: s2
      - id: current1
        type: s2
      - id: current2
        type: s2
      - id: current3
        type: s2
      - id: current4
        type: s2
      - id: current5
        type: s2
      - id: current6
        type: s2
      - id: battery_temperature_1
        type: s2
      - id: battery_temperature_2
        type: s2
      - id: temperature_5v_regulator_1
        type: s2
      - id: temperature_5v_regulator_2
        type: s2
      - id: temperature_3_5v_regulator
        type: s2
      - id: power_amp_temperature
        type: s2
      - id: qpsk_tx_temperature
        type: s2
      - id: fsk_tx_temperature
        type: s2
      - id: pos_x_solar_panel_temperature
        type: s2
      - id: pos_y_solar_panel_temperature
        type: s2
      - id: pos_z_solar_panel_temperature
        type: s2
      - id: neg_x_solar_panel_temperature
        type: s2
      - id: neg_y_solar_panel_temperature
        type: s2
      - id: neg_z_solar_panel_temperature
        type: s2
      - id: bus_tx_temperature
        type: s2
      - id: bus_rx_temperature
        type: s2
      - id: x_gyro_temperature
        type: s2
      - id: y_gyro_temperature
        type: s2
      - id: z_gyro_temperature
        type: s2
      - id: x_gyro_data
        type: s2
      - id: y_gyro_data
        type: s2
      - id: z_gyro_data
        type: s2
      - id: x_magnet_data
        type: s2
      - id: y_magnet_data
        type: s2
      - id: z_magnet_data
        type: s2
      - id: ref_magnet_data
        type: s2
    instances:
      forced_execution_switch_position:
        value: '((switch_information_mask & 0x80) >> 7)'
      heater_switch_position:
        value: '((switch_information_mask & 0x40) >> 6)'
      regulator_3_5_v_switch_position:
        value: '((switch_information_mask & 0x20) >> 5)'
      cdh_switch_position:
        value: '((switch_information_mask & 0x10) >> 4)'
      cam_switch_position:
        value: '((switch_information_mask & 0x08) >> 3)'
      qpsk_switch_position:
        value: '((switch_information_mask & 0x04) >> 2)'
      fsk_switch_position:
        value: '((switch_information_mask & 0x02) >> 1)'
      tpr_switch_position:
        value: '(switch_information_mask & 0x01)'
  hks:
    seq:
      - id: hk
        type: hk
        size-eos: true
  realtime_hk:
    seq:
      - id: hk
        type: hk
        repeat: expr
        repeat-expr: 'repeatedsegment / 78'
    instances:
      nexusframelength:
        value: '_io.size - 16'
        doc: '16 = AX.25 header size in bytes'
      repeatedsegment:
        value: 'nexusframelength - 5'
        doc: '5 = NEXUS header size in bytes'
  fi:
    seq:
      - id: satellite_time
        type: u4
      - id: field_intensity_data
        size: 252
  cam_feprom_status:
    seq:
      - id: rom_status
        type: rom_status
        if: nexusframelength == 14
      - id: rom_sector_status
        type: rom_sector_status
        if: nexusframelength > 14
        repeat: expr
        repeat-expr: 'repeatedsegment / 15'
        doc: |
          14 = size (bytes) of a payload in packet type 1
          15 = size (bytes) of a payload in packet type 2-8
    instances:
      nexusframelength:
        value: '_io.size - 16'
        doc: '16 = AX.25 header size in bytes'
      repeatedsegment:
        value: 'nexusframelength - 5'
        doc: '5 = NEXUS header size in bytes'
  rom_sector_status:
    seq:
      - id: sector_number
        type: u1
      - id: shooting_time
        type: u4
      - id: image_format
        type: u1
      - id: continuous_shooting_num
        type: u2
      - id: data_size
        type: b24
      - id: storage_start_address
        type: b24
  rom_status:
    seq:
      - id: rom_number
        type: u1
      - id: sector_info_mask
        type: u1
        repeat: expr
        repeat-expr: 8
    instances:
      sector_0_data_presence:
        value: '((sector_info_mask[0] & 0x80) >> 7)'
      sector_1_data_presence:
        value: '((sector_info_mask[0] & 0x40) >> 6)'
      sector_2_data_presence:
        value: '((sector_info_mask[0] & 0x20) >> 5)'
      sector_3_data_presence:
        value: '((sector_info_mask[0] & 0x10) >> 4)'
      sector_4_data_presence:
        value: '((sector_info_mask[0] & 0x08) >> 3)'
      sector_5_data_presence:
        value: '((sector_info_mask[0] & 0x04) >> 2)'
      sector_6_data_presence:
        value: '((sector_info_mask[0] & 0x02) >> 1)'
      sector_7_data_presence:
        value: '(sector_info_mask[0] & 0x01)'
      sector_8_data_presence:
        value: '((sector_info_mask[1] & 0x80) >> 7)'
      sector_9_data_presence:
        value: '((sector_info_mask[1] & 0x40) >> 6)'
      sector_10_data_presence:
        value: '((sector_info_mask[1] & 0x20) >> 5)'
      sector_11_data_presence:
        value: '((sector_info_mask[1] & 0x10) >> 4)'
      sector_12_data_presence:
        value: '((sector_info_mask[1] & 0x08) >> 3)'
      sector_13_data_presence:
        value: '((sector_info_mask[1] & 0x04) >> 2)'
      sector_14_data_presence:
        value: '((sector_info_mask[1] & 0x02) >> 1)'
      sector_15_data_presence:
        value: '(sector_info_mask[1] & 0x01)'
      sector_16_data_presence:
        value: '((sector_info_mask[2] & 0x80) >> 7)'
      sector_17_data_presence:
        value: '((sector_info_mask[2] & 0x40) >> 6)'
      sector_18_data_presence:
        value: '((sector_info_mask[2] & 0x20) >> 5)'
      sector_19_data_presence:
        value: '((sector_info_mask[2] & 0x10) >> 4)'
      sector_20_data_presence:
        value: '((sector_info_mask[2] & 0x08) >> 3)'
      sector_21_data_presence:
        value: '((sector_info_mask[2] & 0x04) >> 2)'
      sector_22_data_presence:
        value: '((sector_info_mask[2] & 0x02) >> 1)'
      sector_23_data_presence:
        value: '(sector_info_mask[2] & 0x01)'
      sector_24_data_presence:
        value: '((sector_info_mask[3] & 0x80) >> 7)'
      sector_25_data_presence:
        value: '((sector_info_mask[3] & 0x40) >> 6)'
      sector_26_data_presence:
        value: '((sector_info_mask[3] & 0x20) >> 5)'
      sector_27_data_presence:
        value: '((sector_info_mask[3] & 0x10) >> 4)'
      sector_28_data_presence:
        value: '((sector_info_mask[3] & 0x08) >> 3)'
      sector_29_data_presence:
        value: '((sector_info_mask[3] & 0x04) >> 2)'
      sector_30_data_presence:
        value: '((sector_info_mask[3] & 0x02) >> 1)'
      sector_31_data_presence:
        value: '(sector_info_mask[3] & 0x01)'
      sector_32_data_presence:
        value: '((sector_info_mask[4] & 0x80) >> 7)'
      sector_33_data_presence:
        value: '((sector_info_mask[4] & 0x40) >> 6)'
      sector_34_data_presence:
        value: '((sector_info_mask[4] & 0x20) >> 5)'
      sector_35_data_presence:
        value: '((sector_info_mask[4] & 0x10) >> 4)'
      sector_36_data_presence:
        value: '((sector_info_mask[4] & 0x08) >> 3)'
      sector_37_data_presence:
        value: '((sector_info_mask[4] & 0x04) >> 2)'
      sector_38_data_presence:
        value: '((sector_info_mask[4] & 0x02) >> 1)'
      sector_39_data_presence:
        value: '(sector_info_mask[4] & 0x01)'
      sector_40_data_presence:
        value: '((sector_info_mask[5] & 0x80) >> 7)'
      sector_41_data_presence:
        value: '((sector_info_mask[5] & 0x40) >> 6)'
      sector_42_data_presence:
        value: '((sector_info_mask[5] & 0x20) >> 5)'
      sector_43_data_presence:
        value: '((sector_info_mask[5] & 0x10) >> 4)'
      sector_44_data_presence:
        value: '((sector_info_mask[5] & 0x08) >> 3)'
      sector_45_data_presence:
        value: '((sector_info_mask[5] & 0x04) >> 2)'
      sector_46_data_presence:
        value: '((sector_info_mask[5] & 0x02) >> 1)'
      sector_47_data_presence:
        value: '(sector_info_mask[5] & 0x01)'
      sector_48_data_presence:
        value: '((sector_info_mask[6] & 0x80) >> 7)'
      sector_49_data_presence:
        value: '((sector_info_mask[6] & 0x40) >> 6)'
      sector_50_data_presence:
        value: '((sector_info_mask[6] & 0x20) >> 5)'
      sector_51_data_presence:
        value: '((sector_info_mask[6] & 0x10) >> 4)'
      sector_52_data_presence:
        value: '((sector_info_mask[6] & 0x08) >> 3)'
      sector_53_data_presence:
        value: '((sector_info_mask[6] & 0x04) >> 2)'
      sector_54_data_presence:
        value: '((sector_info_mask[6] & 0x02) >> 1)'
      sector_55_data_presence:
        value: '(sector_info_mask[6] & 0x01)'
      sector_56_data_presence:
        value: '((sector_info_mask[7] & 0x80) >> 7)'
      sector_57_data_presence:
        value: '((sector_info_mask[7] & 0x40) >> 6)'
      sector_58_data_presence:
        value: '((sector_info_mask[7] & 0x20) >> 5)'
      sector_59_data_presence:
        value: '((sector_info_mask[7] & 0x10) >> 4)'
      sector_60_data_presence:
        value: '((sector_info_mask[7] & 0x08) >> 3)'
      sector_61_data_presence:
        value: '((sector_info_mask[7] & 0x04) >> 2)'
      sector_62_data_presence:
        value: '((sector_info_mask[7] & 0x02) >> 1)'
      sector_63_data_presence:
        value: '(sector_info_mask[7] & 0x01)'
