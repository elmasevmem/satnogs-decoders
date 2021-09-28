---
meta:
  id: cute
  endian: be
doc: |
  :field dest_callsign: ax25_frame.ax25_header.dest_callsign_raw.callsign_ror.callsign
  :field src_callsign: ax25_frame.ax25_header.src_callsign_raw.callsign_ror.callsign
  :field src_ssid: ax25_frame.ax25_header.src_ssid_raw.ssid
  :field dest_ssid: ax25_frame.ax25_header.dest_ssid_raw.ssid
  :field rpt_callsign: ax25_frame.ax25_header.repeater.rpt_instance[0].rpt_callsign_raw.callsign_ror.callsign
  :field ctl: ax25_frame.ax25_header.ctl
  :field pid: ax25_frame.payload.pid
  :field ccsds_version: ax25_frame.payload.ax25_info.ccsds_space_packet.packet_primary_header.ccsds_version
  :field packet_type: ax25_frame.payload.ax25_info.ccsds_space_packet.packet_primary_header.packet_type
  :field secondary_header_flag: ax25_frame.payload.ax25_info.ccsds_space_packet.packet_primary_header.secondary_header_flag
  :field application_process_id: ax25_frame.payload.ax25_info.ccsds_space_packet.packet_primary_header.application_process_id
  :field sequence_flag: ax25_frame.payload.ax25_info.ccsds_space_packet.packet_primary_header.sequence_flag
  :field packet_id: ax25_frame.payload.ax25_info.ccsds_space_packet.packet_primary_header.packet_id
  :field data_length: ax25_frame.payload.ax25_info.ccsds_space_packet.packet_primary_header.data_length
  :field time_stamp_seconds: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.secondary_header.time_stamp_seconds
  :field sub_seconds: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.secondary_header.sub_seconds
  :field soh_l0_wdt_2sec_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_wdt_2sec_cnt
  :field soh_l0_reset_armed: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_reset_armed
  :field soh_l0_wdt_stat: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_wdt_stat
  :field soh_l0_wdt_en: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_wdt_en
  :field soh_l0_table_select: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_table_select
  :field soh_l0_boot_relay: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_boot_relay
  :field soh_l0_l0_acpt_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_l0_acpt_cnt
  :field soh_l0_l0_rjct_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_l0_rjct_cnt
  :field soh_l0_hw_sec_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_hw_sec_cnt
  :field soh_l0_time_tag: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_time_tag
  :field soh_l0_pld_tlm_ack_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_pld_tlm_ack_cnt
  :field soh_l0_pld_cmd_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_pld_cmd_cnt
  :field soh_l0_pld_tlm_to_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_pld_tlm_to_cnt
  :field soh_l0_pld_nak_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_pld_nak_cnt
  :field soh_l0_spare_end_l: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_spare_end_l
  :field soh_l0_spare_end_h: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_l0.soh_l0_spare_end_h
  :field soh_command_tlm_cmd_status: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_command_tlm.soh_command_tlm_cmd_status
  :field soh_command_tlm_realtime_cmd_accept_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_command_tlm.soh_command_tlm_realtime_cmd_accept_cnt
  :field soh_command_tlm_realtime_command_reject_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_command_tlm.soh_command_tlm_realtime_command_reject_cnt
  :field soh_command_tlm_stored_command_accept_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_command_tlm.soh_command_tlm_stored_command_accept_cnt
  :field soh_command_tlm_macros_executoing_pack1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_command_tlm.soh_command_tlm_macros_executoing_pack1
  :field soh_command_tlm_macros_executoing_pack2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_command_tlm.soh_command_tlm_macros_executoing_pack2
  :field soh_general_scrub_status_overall: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_general.soh_general_scrub_status_overall
  :field soh_general_image_booted: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_general.soh_general_image_booted
  :field soh_general_image_auto_failover: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_general.soh_general_image_auto_failover
  :field soh_time_tai_seconds: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_time.soh_time_tai_seconds
  :field soh_time_time_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_time.soh_time_time_valid
  :field soh_refs_position_wrt_eci1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_refs.soh_refs_position_wrt_eci1
  :field soh_refs_position_wrt_eci2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_refs.soh_refs_position_wrt_eci2
  :field soh_refs_position_wrt_eci3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_refs.soh_refs_position_wrt_eci3
  :field soh_refs_velocity_wrt_eci1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_refs.soh_refs_velocity_wrt_eci1
  :field soh_refs_velocity_wrt_eci2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_refs.soh_refs_velocity_wrt_eci2
  :field soh_refs_velocity_wrt_eci3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_refs.soh_refs_velocity_wrt_eci3
  :field soh_refs_refs_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_refs.soh_refs_refs_valid
  :field soh_att_det_q_body_wrt_eci1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_q_body_wrt_eci1
  :field soh_att_det_q_body_wrt_eci2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_q_body_wrt_eci2
  :field soh_att_det_q_body_wrt_eci3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_q_body_wrt_eci3
  :field soh_att_det_q_body_wrt_eci4: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_q_body_wrt_eci4
  :field soh_att_det_body_rate1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_body_rate1
  :field soh_att_det_body_rate2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_body_rate2
  :field soh_att_det_body_rate3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_body_rate3
  :field soh_att_det_bad_att_timer: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_bad_att_timer
  :field soh_att_det_bad_rate_timer: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_bad_rate_timer
  :field soh_att_det_reinit_count: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_reinit_count
  :field soh_att_det_attitude_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_attitude_valid
  :field soh_att_det_meas_att_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_meas_att_valid
  :field soh_att_det_meas_rate_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_meas_rate_valid
  :field soh_att_det_trackder_used: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_det.soh_att_det_trackder_used
  :field soh_att_cmd_hr_cycle_safe_mode: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_cmd.soh_att_cmd_hr_cycle_safe_mode
  :field soh_att_cmd_rotisserie_rate: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_cmd.soh_att_cmd_rotisserie_rate
  :field soh_att_cmd_adcs_mode: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_cmd.soh_att_cmd_adcs_mode
  :field soh_att_cmd_safe_mode_reason: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_cmd.soh_att_cmd_safe_mode_reason
  :field soh_att_cmd_recommend_sun_point: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_cmd.soh_att_cmd_recommend_sun_point
  :field soh_rw_drive_filtered_speed_rpm1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_rw_drive.soh_rw_drive_filtered_speed_rpm1
  :field soh_rw_drive_filtered_speed_rpm2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_rw_drive.soh_rw_drive_filtered_speed_rpm2
  :field soh_rw_drive_filtered_speed_rpm3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_rw_drive.soh_rw_drive_filtered_speed_rpm3
  :field soh_tracker_operating_mode: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker.soh_tracker_operating_mode
  :field soh_tracker_star_id_step: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker.soh_tracker_star_id_step
  :field soh_tracker_att_status: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker.soh_tracker_att_status
  :field soh_tracker_num_attitude_stars: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker.soh_tracker_num_attitude_stars
  :field soh_att_ctrl_position_error1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_ctrl.soh_att_ctrl_position_error1
  :field soh_att_ctrl_position_error2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_ctrl.soh_att_ctrl_position_error2
  :field soh_att_ctrl_position_error3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_ctrl.soh_att_ctrl_position_error3
  :field soh_att_ctrl_time_into_search: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_ctrl.soh_att_ctrl_time_into_search
  :field soh_att_ctrl_wait_timer: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_ctrl.soh_att_ctrl_wait_timer
  :field soh_att_ctrl_sun_point_angle_error: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_ctrl.soh_att_ctrl_sun_point_angle_error
  :field soh_att_ctrl_sun_point_state: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_att_ctrl.soh_att_ctrl_sun_point_state
  :field soh_momentum_momentum_vector_body1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_momentum_vector_body1
  :field soh_momentum_momentum_vector_body2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_momentum_vector_body2
  :field soh_momentum_momentum_vector_body3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_momentum_vector_body3
  :field soh_momentum_duty_cycle1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_duty_cycle1
  :field soh_momentum_duty_cycle2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_duty_cycle2
  :field soh_momentum_duty_cycle3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_duty_cycle3
  :field soh_momentum_torque_rod_mode1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_torque_rod_mode1
  :field soh_momentum_torque_rod_mode2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_torque_rod_mode2
  :field soh_momentum_torque_rod_mode3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_torque_rod_mode3
  :field soh_momentum_mag_source_used: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_mag_source_used
  :field soh_momentum_momentum_vector_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_momentum.soh_momentum_momentum_vector_valid
  :field soh_css_sun_vector_body1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_css.soh_css_sun_vector_body1
  :field soh_css_sun_vector_body2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_css.soh_css_sun_vector_body2
  :field soh_css_sun_vector_body3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_css.soh_css_sun_vector_body3
  :field soh_css_sun_vector_status: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_css.soh_css_sun_vector_status
  :field soh_css_sun_sensor_used: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_css.soh_css_sun_sensor_used
  :field soh_mag_mag_vector_body1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_mag.soh_mag_mag_vector_body1
  :field soh_mag_mag_vector_body2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_mag.soh_mag_mag_vector_body2
  :field soh_mag_mag_vector_body3: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_mag.soh_mag_mag_vector_body3
  :field soh_mag_mag_vector_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_mag.soh_mag_mag_vector_valid
  :field soh_imu_new_packet_count: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_imu.soh_imu_new_packet_count
  :field soh_imu_imu_vector_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_imu.soh_imu_imu_vector_valid
  :field soh_clock_sync_hr_run_count: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_clock_sync.soh_clock_sync_hr_run_count
  :field soh_clock_sync_hr_exec_time_ms: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_clock_sync.soh_clock_sync_hr_exec_time_ms
  :field soh_analogs_box1_temp: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_analogs.soh_analogs_box1_temp
  :field soh_analogs_bus_voltage: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_analogs.soh_analogs_bus_voltage
  :field soh_analogs_battery_voltage: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_analogs.soh_analogs_battery_voltage
  :field soh_analogs_battery_current: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_analogs.soh_analogs_battery_current
  :field soh_tracker2_operating_mode: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker2.soh_tracker2_operating_mode
  :field soh_tracker2_star_id_step: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker2.soh_tracker2_star_id_step
  :field soh_tracker2_att_status: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker2.soh_tracker2_att_status
  :field soh_tracker2_num_attitude_stars: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker2.soh_tracker2_num_attitude_stars
  :field soh_gps_gps_lock_cnt: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_gps.soh_gps_gps_lock_cnt
  :field soh_gps_gps_valid: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_gps.soh_gps_gps_valid
  :field soh_gps_gps_enable: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_gps.soh_gps_gps_enable
  :field soh_event_check_latched_resp_fire_pack1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_event_check.soh_event_check_latched_resp_fire_pack1
  :field soh_event_check_latched_resp_fire_pack2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_event_check.soh_event_check_latched_resp_fire_pack2
  :field soh_radio_sd_minute_cur: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sd_minute_cur
  :field soh_radio_sd_percent_used_total: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sd_percent_used_total
  :field soh_radio_sd_ok: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sd_ok
  :field soh_radio_sd_fault_count: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sd_fault_count
  :field soh_radio_sdr_tx_tx_frames: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sdr_tx_tx_frames
  :field soh_radio_sdr_tx_temp: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sdr_tx_temp
  :field soh_radio_tx_comm_error: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_tx_comm_error
  :field soh_radio_sq_channel: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sq_channel
  :field soh_radio_sq_trap_count: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sq_trap_count
  :field soh_radio_sq_temp: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_radio.soh_radio_sq_temp
  :field soh_tracker_ctrl_aid_status1: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker_ctrl.soh_tracker_ctrl_aid_status1
  :field soh_tracker_ctrl_aid_status2: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker_ctrl.soh_tracker_ctrl_aid_status2
  :field soh_tracker_ctrl_star_id_status: ax25_frame.payload.ax25_info.ccsds_space_packet.data_section.user_data_field.soh_tracker_ctrl.soh_tracker_ctrl_star_id_status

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
            - '"CUTE  "'
            - '"BCT   "'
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
      - id: ccsds_space_packet
        type: ccsds_space_packet_t
  ccsds_space_packet_t:
    seq:
      - id: packet_primary_header
        type: packet_primary_header_t
        size: 6
      - id: data_section
        type: data_section_t
  packet_primary_header_t:
    seq:
      - id: ccsds_version
        type: b3
      # packet_identification
      - id: packet_type
        type: b1
      - id: secondary_header_flag
        type: b1
      - id: application_process_id
        type: b11
        doc: |
          For Idle Packets the APID shall be ‘11111111111’, i.e., ‘all ones’.
      # packet_sequence_control
      - id: sequence_flag
        type: b2
        doc: |
          The Sequence Flags shall be set as follows:
          a)‘00’ if the Space Packet contains a continuation segment of User Data;
          b)‘01’ if the Space Packet contains the first segment of User Data;
          c)‘10’ if the Space Packet contains the last segment of User Data;
          d)‘11’ if the Space Packet contains unsegmented User Data.
          If the Octet String service is invoked at any point within the LDP,
          the Sequence Flags must always be set to ‘11’, since segmentation is
          not allowed within the Octet String service.
      - id: packet_id
        type: b14
      - id: data_length
        type: b16
  data_section_t:
    seq:
      - id: secondary_header
        type: secondary_header_t
        size: 6
        if: _parent.packet_primary_header.secondary_header_flag
      - id: user_data_field
        type:
          switch-on: _parent.packet_primary_header.application_process_id
          cases:
            0x56: cute_bct_soh_t
  secondary_header_t:
    doc: |
      The Secondary Header is a feature of the Space Packet which allows
      additional types of information that may be useful to the user
      application (e.g., a time code) to be included.
      See: 4.1.3.2 in CCSDS 133.0-B-1
    seq:
      - id: time_stamp_seconds
        type: b32
      - id: sub_seconds
        type: b8
      - id: pad
        type: b1
  cute_bct_fsw_t:
    seq:
      - id: bct_fsw_data
        size-eos: true
  soh_l0_t:
    seq:
      - id: soh_l0_wdt_2sec_cnt
        type: b3
      - id: soh_l0_reset_armed
        type: b1
      - id: soh_l0_wdt_stat
        type: b1
      - id: soh_l0_wdt_en
        type: b1
      - id: soh_l0_table_select
        type: b1
      - id: soh_l0_boot_relay
        type: b1
      - id: soh_l0_l0_acpt_cnt
        type: b8
      - id: soh_l0_l0_rjct_cnt
        type: b8
      - id: soh_l0_hw_sec_cnt
        type: b8
      - id: pad0
        type: b32
      - id: pad0_1
        type: b32
      - id: soh_l0_time_tag
        type: b32
      - id: pad1
        type: b32
      - id: soh_l0_pld_tlm_ack_cnt
        type: b8
      - id: soh_l0_pld_cmd_cnt
        type: b8
      - id: soh_l0_pld_tlm_to_cnt
        type: b8
      - id: soh_l0_pld_nak_cnt
        type: b8
      - id: soh_l0_spare_end_l
        type: b32
      - id: soh_l0_spare_end_h
        type: b32
  soh_command_tlm_t:
    seq:
      - id: soh_command_tlm_cmd_status
        type: b8
      - id: soh_command_tlm_realtime_cmd_accept_cnt
        type: b8
      - id: soh_command_tlm_realtime_command_reject_cnt
        type: b8
      - id: soh_command_tlm_stored_command_accept_cnt
        type: b8
      - id: soh_command_tlm_macros_executoing_pack1
        type: b8
      - id: soh_command_tlm_macros_executoing_pack2
        type: b8
  soh_general_t:
    seq:
      - id: soh_general_scrub_status_overall
        type: b8
      - id: soh_general_image_booted
        type: b8
      - id: soh_general_image_auto_failover
        type: b8
  soh_time_t:
    seq:
      - id: soh_time_tai_seconds
        type: b32
      - id: soh_time_time_valid
        type: b8
  soh_refs_t:
    seq:
      - id: soh_refs_position_wrt_eci1
        type: b32
      - id: soh_refs_position_wrt_eci2
        type: b32
      - id: soh_refs_position_wrt_eci3
        type: b32
      - id: soh_refs_velocity_wrt_eci1
        type: b32
      - id: soh_refs_velocity_wrt_eci2
        type: b32
      - id: soh_refs_velocity_wrt_eci3
        type: b32
      - id: soh_refs_refs_valid
        type: b8
  soh_att_det_t:
    seq:
      - id: soh_att_det_q_body_wrt_eci1
        type: b32
      - id: soh_att_det_q_body_wrt_eci2
        type: b32
      - id: soh_att_det_q_body_wrt_eci3
        type: b32
      - id: soh_att_det_q_body_wrt_eci4
        type: b32
      - id: soh_att_det_body_rate1
        type: b32
      - id: soh_att_det_body_rate2
        type: b32
      - id: soh_att_det_body_rate3
        type: b32
      - id: soh_att_det_bad_att_timer
        type: b32
      - id: soh_att_det_bad_rate_timer
        type: b32
      - id: soh_att_det_reinit_count
        type: b32
      - id: soh_att_det_attitude_valid
        type: b8
      - id: soh_att_det_meas_att_valid
        type: b8
      - id: soh_att_det_meas_rate_valid
        type: b8
      - id: soh_att_det_trackder_used
        type: b8
  soh_att_cmd_t:
    seq:
      - id: soh_att_cmd_hr_cycle_safe_mode
        type: b32
      - id: soh_att_cmd_rotisserie_rate
        type: b16
      - id: soh_att_cmd_adcs_mode
        type: b8
      - id: soh_att_cmd_safe_mode_reason
        type: b8
      - id: soh_att_cmd_recommend_sun_point
        type: b8
  soh_rw_drive_t:
    seq:
      - id: soh_rw_drive_filtered_speed_rpm1
        type: b16
      - id: soh_rw_drive_filtered_speed_rpm2
        type: b16
      - id: soh_rw_drive_filtered_speed_rpm3
        type: b16
  soh_tracker_t:
    seq:
      - id: soh_tracker_operating_mode
        type: b8
      - id: soh_tracker_star_id_step
        type: b8
      - id: soh_tracker_att_status
        type: b8
      - id: soh_tracker_num_attitude_stars
        type: b8
  soh_att_ctrl_t:
    seq:
      - id: soh_att_ctrl_position_error1
        type: b32
      - id: soh_att_ctrl_position_error2
        type: b32
      - id: soh_att_ctrl_position_error3
        type: b32
      - id: soh_att_ctrl_time_into_search
        type: b16
      - id: soh_att_ctrl_wait_timer
        type: b16
      - id: soh_att_ctrl_sun_point_angle_error
        type: b16
      - id: soh_att_ctrl_sun_point_state
        type: b8
  soh_momentum_t:
    seq:
      - id: soh_momentum_momentum_vector_body1
        type: b16
      - id: soh_momentum_momentum_vector_body2
        type: b16
      - id: soh_momentum_momentum_vector_body3
        type: b16
      - id: soh_momentum_duty_cycle1
        type: b8
      - id: soh_momentum_duty_cycle2
        type: b8
      - id: soh_momentum_duty_cycle3
        type: b8
      - id: soh_momentum_torque_rod_mode1
        type: b8
      - id: soh_momentum_torque_rod_mode2
        type: b8
      - id: soh_momentum_torque_rod_mode3
        type: b8
      - id: soh_momentum_mag_source_used
        type: b8
      - id: soh_momentum_momentum_vector_valid
        type: b8
  soh_css_t:
    seq:
      - id: soh_css_sun_vector_body1
        type: b16
      - id: soh_css_sun_vector_body2
        type: b16
      - id: soh_css_sun_vector_body3
        type: b16
      - id: soh_css_sun_vector_status
        type: b8
      - id: soh_css_sun_sensor_used
        type: b8
  soh_mag_t:
    seq:
      - id: soh_mag_mag_vector_body1
        type: b16
      - id: soh_mag_mag_vector_body2
        type: b16
      - id: soh_mag_mag_vector_body3
        type: b16
      - id: soh_mag_mag_vector_valid
        type: b8
  soh_imu_t:
    seq:
      - id: soh_imu_new_packet_count
        type: b8
      - id: soh_imu_imu_vector_valid
        type: b8
  soh_clock_sync_t:
    seq:
      - id: soh_clock_sync_hr_run_count
        type: b32
      - id: soh_clock_sync_hr_exec_time_ms
        type: b8
  soh_analogs_t:
    seq:
      - id: soh_analogs_box1_temp
        type: b16
      - id: soh_analogs_bus_voltage
        type: b16
      - id: soh_analogs_battery_voltage
        type: b16
      - id: soh_analogs_battery_current
        type: b16
  soh_tracker2_t:
    seq:
      - id: soh_tracker2_operating_mode
        type: b8
      - id: soh_tracker2_star_id_step
        type: b8
      - id: soh_tracker2_att_status
        type: b8
      - id: soh_tracker2_num_attitude_stars
        type: b8
  soh_gps_t:
    seq:
      - id: soh_gps_gps_lock_cnt
        type: b16
      - id: soh_gps_gps_valid
        type: b8
      - id: soh_gps_gps_enable
        type: b8
  soh_event_check_t:
    seq:
      - id: soh_event_check_latched_resp_fire_pack1
        type: b8
      - id: soh_event_check_latched_resp_fire_pack2
        type: b8
  soh_radio_t:
    seq:
      - id: soh_radio_sd_minute_cur
        type: b32
      - id: soh_radio_sd_percent_used_total
        type: b8
      - id: soh_radio_sd_ok
        type: b8
      - id: soh_radio_sd_fault_count
        type: b8
      - id: soh_radio_sdr_tx_tx_frames
        type: b32
      - id: soh_radio_sdr_tx_temp
        type: b8
      - id: soh_radio_tx_comm_error
        type: b8
      - id: soh_radio_sq_channel
        type: b8
      - id: soh_radio_sq_trap_count
        type: b8
      - id: soh_radio_sq_temp
        type: b8
  soh_tracker_ctrl_t:
    seq:
      - id: soh_tracker_ctrl_aid_status1
        type: b8
      - id: soh_tracker_ctrl_aid_status2
        type: b8
      - id: soh_tracker_ctrl_star_id_status
        type: b8
  cute_bct_soh_t:
    seq:
      - id: soh_l0
        type: soh_l0_t
      - id: soh_command_tlm
        type: soh_command_tlm_t
      - id: soh_general
        type: soh_general_t
      - id: soh_time
        type: soh_time_t
      - id: soh_refs
        type: soh_refs_t
      - id: soh_att_det
        type: soh_att_det_t
      - id: soh_att_cmd
        type: soh_att_cmd_t
      - id: soh_rw_drive
        type: soh_rw_drive_t
      - id: soh_tracker
        type: soh_tracker_t
      - id: soh_att_ctrl
        type: soh_att_ctrl_t
      - id: soh_momentum
        type: soh_momentum_t
      - id: soh_css
        type: soh_css_t
      - id: soh_mag
        type: soh_mag_t
      - id: soh_imu
        type: soh_imu_t
      - id: soh_clock_sync
        type: soh_clock_sync_t
      - id: soh_analogs
        type: soh_analogs_t
      - id: soh_tracker2
        type: soh_tracker2_t
      - id: soh_gps
        type: soh_gps_t
      - id: soh_event_check
        type: soh_event_check_t
      - id: soh_radio
        type: soh_radio_t
      - id: soh_tracker_ctrl
        type: soh_tracker_ctrl_t
