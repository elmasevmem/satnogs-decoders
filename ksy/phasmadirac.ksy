---
meta:
  id: phasmadirac
  title: PHASMA-DIRAC telemetry
  endian: be
  bit-endian: be
doc: |
  PHASMA-DIRAC telemetry.

  A USLP transfer frame that carries one CCSDS Space Packet; the
  APID of the packet selects its parameters, which are packed bit
  after bit. Generated from the XTCE of
  phasma-operations 50d3be31 (services/yamcs/xtce) by contrib/xtce_bits_to_ksy.py;
  change the XTCE and generate again rather than editing this file.

  Packets:
    APID 100: ping_response
    APID 101: cmd_acknowledgement (Telecommand acknowledgement response)
    APID 102: telemetry_basic (Basic telemetry of the board)
    APID 103: telemetry_power (Telemetry related to power subsystems of the board)
    APID 104: telemetry_health (Board health related telemetry)
    APID 105: telemetry_config (Software and hardware configuration)
    APID 106: telemetry_fpga (Telemetry related to FPGA)
    APID 107: telemetry_radio (Telemetry related to radio subsystems of the board)
    APID 108: telemetry_time (Telemetry related to time)
    APID 109: storage_status (Storage Status)
    APID 110: bootloader_info (Bootloader information)
    APID 111: storage_ls
    APID 112: storage_read
    APID 113: storage_fstats
    APID 114: telemetry_settings
    APID 115: ring_buffer_logs
    APID 116: disk_raw_read_resp (Reasponse for a disk raw read telecommand)
    APID 117: ota_resp (Reasponse for an OTA telecommand)
    APID 118: ota_sessions_info (Information about all OTA sessions)
    APID 200: eps_telemetry (Electrical Power System (EPS) Telemetry)
    APID 201: eps_status (Electrical Power System (EPS) Status)
    APID 202: subsystems_states (Operational state of all available subsystems)
    APID 203: bat_status (EPS Battery Pack Status)
    APID 204: bat_tlm (EPS Battery Pack Telemetry)
    APID 205: adcs_cubesense_tlm (ADCS CubeSense telemetry)
    APID 206: adcs_cubecomputer_tlm (ADCS CubeComputer telemetry)
    APID 207: telemetry_mission_settings (Get mission specific settings)
    APID 208: adcs_wheels_tlm (ADCS Reaction Wheels telemetry)
    APID 209: antenna_status

  :field uslp_spacecraft_id: uslp.spacecraft_id
  :field uslp_vcid: uslp.vcid
  :field uslp_map_id: uslp.map_id
  :field packet_apid: packet.apid
  :field packet_sequence_count: packet.sequence_count
  :field success: packet.payload.success
  :field uptime_ms: packet.payload.uptime_ms
  :field boot_cnt: packet.payload.boot_cnt
  :field uhf_enabled: packet.payload.uhf_enabled
  :field uhf_dir: packet.payload.uhf_dir
  :field uhf_state: packet.payload.uhf_state
  :field uhf_filter: packet.payload.uhf_filter
  :field uhf_tx_freq: packet.payload.uhf_tx_freq
  :field uhf_rx_freq: packet.payload.uhf_rx_freq
  :field uhf_stats_tx_frames: packet.payload.uhf_stats_tx_frames
  :field uhf_stats_tx_frames_fail: packet.payload.uhf_stats_tx_frames_fail
  :field uhf_stats_tx_frames_drop: packet.payload.uhf_stats_tx_frames_drop
  :field uhf_stats_rx_frames: packet.payload.uhf_stats_rx_frames
  :field uhf_stats_rx_frames_inval: packet.payload.uhf_stats_rx_frames_inval
  :field uhf_stats_rx_frames_drop: packet.payload.uhf_stats_rx_frames_drop
  :field uhf_stats_last_rx_ts: packet.payload.uhf_stats_last_rx_ts
  :field uhf_stats_last_rssi: packet.payload.uhf_stats_last_rssi
  :field uhf_stats_last_valid_rx_ts: packet.payload.uhf_stats_last_valid_rx_ts
  :field uhf_stats_last_valid_rssi: packet.payload.uhf_stats_last_valid_rssi
  :field sband_enabled: packet.payload.sband_enabled
  :field sband_dir: packet.payload.sband_dir
  :field sband_state: packet.payload.sband_state
  :field sband_mixer_lock: packet.payload.sband_mixer_lock
  :field sband_filter: packet.payload.sband_filter
  :field sband_tx_freq: packet.payload.sband_tx_freq
  :field sband_rx_freq: packet.payload.sband_rx_freq
  :field sband_stats_tx_frames: packet.payload.sband_stats_tx_frames
  :field sband_stats_tx_frames_fail: packet.payload.sband_stats_tx_frames_fail
  :field sband_stats_tx_frames_drop: packet.payload.sband_stats_tx_frames_drop
  :field sband_stats_rx_frames: packet.payload.sband_stats_rx_frames
  :field sband_stats_rx_frames_inval: packet.payload.sband_stats_rx_frames_inval
  :field sband_stats_rx_frames_drop: packet.payload.sband_stats_rx_frames_drop
  :field sband_stats_last_rx_ts: packet.payload.sband_stats_last_rx_ts
  :field sband_stats_last_rssi: packet.payload.sband_stats_last_rssi
  :field sband_stats_last_valid_rx_ts: packet.payload.sband_stats_last_valid_rx_ts
  :field sband_stats_last_valid_rssi: packet.payload.sband_stats_last_valid_rssi
  :field power_rf_5v_en: packet.payload.power_rf_5v_en
  :field power_fpga_en: packet.payload.power_fpga_en
  :field power_can1_en: packet.payload.power_can1_en
  :field power_can1_low_pwr: packet.payload.power_can1_low_pwr
  :field power_can2_en: packet.payload.power_can2_en
  :field power_can2_low_pwr: packet.payload.power_can2_low_pwr
  :field power_uhf_en: packet.payload.power_uhf_en
  :field power_sband_en: packet.payload.power_sband_en
  :field power_vin: packet.payload.power_vin
  :field power_iin: packet.payload.power_iin
  :field power_fpga_current: packet.payload.power_fpga_current
  :field power_d_3v3_current: packet.payload.power_d_3v3_current
  :field power_rf_5v_current: packet.payload.power_rf_5v_current
  :field power_emc1702_power: packet.payload.power_emc1702_power
  :field power_efuses_power: packet.payload.power_efuses_power
  :field power_vbat: packet.payload.power_vbat
  :field power_rf_5v_pgood: packet.payload.power_rf_5v_pgood
  :field power_fpga_pgood: packet.payload.power_fpga_pgood
  :field power_uhf_pgood: packet.payload.power_uhf_pgood
  :field power_sband_pgood: packet.payload.power_sband_pgood
  :field sens_temp_pcb: packet.payload.sens_temp_pcb
  :field sens_temp_uhf_pa: packet.payload.sens_temp_uhf_pa
  :field sens_temp_sband_pa: packet.payload.sens_temp_sband_pa
  :field sens_temp_uhf_alert: packet.payload.sens_temp_uhf_alert
  :field sens_temp_sband_alert: packet.payload.sens_temp_sband_alert
  :field rst_reason_reset_temperature: packet.payload.rst_reason_reset_temperature
  :field rst_reason_reset_user: packet.payload.rst_reason_reset_user
  :field rst_reason_reset_hardware: packet.payload.rst_reason_reset_hardware
  :field rst_reason_reset_clock: packet.payload.rst_reason_reset_clock
  :field rst_reason_reset_pll: packet.payload.rst_reason_reset_pll
  :field rst_reason_reset_parity: packet.payload.rst_reason_reset_parity
  :field rst_reason_reset_cpu_lockup: packet.payload.rst_reason_reset_cpu_lockup
  :field rst_reason_reset_low_power_wake: packet.payload.rst_reason_reset_low_power_wake
  :field rst_reason_reset_security: packet.payload.rst_reason_reset_security
  :field rst_reason_reset_debug: packet.payload.rst_reason_reset_debug
  :field rst_reason_reset_watchdog: packet.payload.rst_reason_reset_watchdog
  :field rst_reason_reset_por: packet.payload.rst_reason_reset_por
  :field rst_reason_reset_brownout: packet.payload.rst_reason_reset_brownout
  :field rst_reason_reset_software: packet.payload.rst_reason_reset_software
  :field rst_reason_reset_pin: packet.payload.rst_reason_reset_pin
  :field thermal_monitor_sensors_state_uhf_triggered: packet.payload.thermal_monitor_sensors_state_uhf_triggered
  :field thermal_monitor_sensors_state_sband_triggered: packet.payload.thermal_monitor_sensors_state_sband_triggered
  :field thermal_monitor_sensors_state_uhf_sensor_valid: packet.payload.thermal_monitor_sensors_state_uhf_sensor_valid
  :field thermal_monitor_sensors_state_sband_sensor_valid: packet.payload.thermal_monitor_sensors_state_sband_sensor_valid
  :field thermal_monitor_sensors_state_pcb_sensor_valid: packet.payload.thermal_monitor_sensors_state_pcb_sensor_valid
  :field exception: packet.payload.exception
  :field ver_hw_major: packet.payload.ver_hw_major
  :field ver_hw_minor: packet.payload.ver_hw_minor
  :field ver_hw_patch: packet.payload.ver_hw_patch
  :field ver_lib_major: packet.payload.ver_lib_major
  :field ver_lib_minor: packet.payload.ver_lib_minor
  :field ver_lib_patch: packet.payload.ver_lib_patch
  :field ver_lib_git_hash: packet.payload.ver_lib_git_hash
  :field ver_fw_major: packet.payload.ver_fw_major
  :field ver_fw_minor: packet.payload.ver_fw_minor
  :field ver_fw_patch: packet.payload.ver_fw_patch
  :field ver_fw_git_hash: packet.payload.ver_fw_git_hash
  :field uhf_tx_inhibit: packet.payload.uhf_tx_inhibit
  :field sband_tx_inhibit: packet.payload.sband_tx_inhibit
  :field fpga_enabled: packet.payload.fpga_enabled
  :field fpga_done: packet.payload.fpga_done
  :field fpga_emmc: packet.payload.fpga_emmc
  :field fpga_rx_irq: packet.payload.fpga_rx_irq
  :field fpga_ip_rst: packet.payload.fpga_ip_rst
  :field fpga_boot_mode: packet.payload.fpga_boot_mode
  :field pll_clk_src: packet.payload.pll_clk_src
  :field current_time_epoch_ms_time_src: packet.payload.current_time_epoch_ms_time_src
  :field current_time_epoch_ms_time_ms: packet.payload.current_time_epoch_ms_time_ms
  :field gnss_info_satellites_cnt: packet.payload.gnss_info_satellites_cnt
  :field gnss_info_hdop: packet.payload.gnss_info_hdop
  :field gnss_info_fix_status: packet.payload.gnss_info_fix_status
  :field gnss_info_fix_quality: packet.payload.gnss_info_fix_quality
  :field gnss_utc_hour: packet.payload.gnss_utc_hour
  :field gnss_utc_minute: packet.payload.gnss_utc_minute
  :field gnss_utc_millisecond: packet.payload.gnss_utc_millisecond
  :field gnss_utc_month_day: packet.payload.gnss_utc_month_day
  :field gnss_utc_month: packet.payload.gnss_utc_month
  :field gnss_utc_century_year: packet.payload.gnss_utc_century_year
  :field gnss_nav_latitude: packet.payload.gnss_nav_latitude
  :field gnss_nav_longtitude: packet.payload.gnss_nav_longtitude
  :field gnss_nav_bearing: packet.payload.gnss_nav_bearing
  :field gnss_nav_speed: packet.payload.gnss_nav_speed
  :field gnss_nav_altitude: packet.payload.gnss_nav_altitude
  :field gnss_last_gnss_update_uptime: packet.payload.gnss_last_gnss_update_uptime
  :field gnss_last_nmea_update_uptime: packet.payload.gnss_last_nmea_update_uptime
  :field storage_enabled: packet.payload.storage_enabled
  :field storage_mounted: packet.payload.storage_mounted
  :field storage_direction: packet.payload.storage_direction
  :field blinfo_mode: packet.payload.blinfo_mode
  :field blinfo_signature_type: packet.payload.blinfo_signature_type
  :field blinfo_recovery: packet.payload.blinfo_recovery
  :field blinfo_running_slot: packet.payload.blinfo_running_slot
  :field blinfo_bootloader_version_major: packet.payload.blinfo_bootloader_version_major
  :field blinfo_bootloader_version_minor: packet.payload.blinfo_bootloader_version_minor
  :field blinfo_bootloader_version_patch: packet.payload.blinfo_bootloader_version_patch
  :field blinfo_max_application_size: packet.payload.blinfo_max_application_size
  :field is_img_confirmed: packet.payload.is_img_confirmed
  :field slot0_info_size: packet.payload.slot0_info_size
  :field slot0_info_version_major: packet.payload.slot0_info_version_major
  :field slot0_info_version_minor: packet.payload.slot0_info_version_minor
  :field slot0_info_version_patch: packet.payload.slot0_info_version_patch
  :field slot1_info_size: packet.payload.slot1_info_size
  :field slot1_info_version_major: packet.payload.slot1_info_version_major
  :field slot1_info_version_minor: packet.payload.slot1_info_version_minor
  :field slot1_info_version_patch: packet.payload.slot1_info_version_patch
  :field storage_ls_result: packet.payload.storage_ls_result
  :field storage_read_size: packet.payload.storage_read_size
  :field filename: packet.payload.storage_fstats_result_filename
  :field size: packet.payload.storage_fstats_result_size
  :field type: packet.payload.storage_fstats_result_type
  :field io_wdt_period_min: packet.payload.io_wdt_period_min
  :field uhf_radio_params_tx_freq: packet.payload.uhf_radio_params_tx_freq
  :field uhf_radio_params_rx_freq: packet.payload.uhf_radio_params_rx_freq
  :field uhf_radio_params_tx_en: packet.payload.uhf_radio_params_tx_en
  :field uhf_radio_params_tx_gain: packet.payload.uhf_radio_params_tx_gain
  :field uhf_radio_params_rffe_params_rx_range_min: packet.payload.uhf_radio_params_rffe_params_rx_range_min
  :field uhf_radio_params_rffe_params_rx_range_max: packet.payload.uhf_radio_params_rffe_params_rx_range_max
  :field uhf_radio_params_rffe_params_tx_range_min: packet.payload.uhf_radio_params_rffe_params_tx_range_min
  :field uhf_radio_params_rffe_params_tx_range_max: packet.payload.uhf_radio_params_rffe_params_tx_range_max
  :field uhf_radio_params_rffe_params_agc0_range_min: packet.payload.uhf_radio_params_rffe_params_agc0_range_min
  :field uhf_radio_params_rffe_params_agc0_range_max: packet.payload.uhf_radio_params_rffe_params_agc0_range_max
  :field uhf_radio_params_rffe_params_gain0_range_min: packet.payload.uhf_radio_params_rffe_params_gain0_range_min
  :field uhf_radio_params_rffe_params_gain0_range_max: packet.payload.uhf_radio_params_rffe_params_gain0_range_max
  :field uhf_radio_params_rffe_params_agc0_calib_slope: packet.payload.uhf_radio_params_rffe_params_agc0_calib_slope
  :field uhf_radio_params_rffe_params_agc0_calib_intrcpt: packet.payload.uhf_radio_params_rffe_params_agc0_calib_intrcpt
  :field uhf_radio_params_rffe_params_gain0_calib_slope: packet.payload.uhf_radio_params_rffe_params_gain0_calib_slope
  :field uhf_radio_params_rffe_params_gain0_calib_intrcpt: packet.payload.uhf_radio_params_rffe_params_gain0_calib_intrcpt
  :field uhf_radio_params_filter: packet.payload.uhf_radio_params_filter
  :field uhf_radio_params_gain_mode_gain0_mode: packet.payload.uhf_radio_params_gain_mode_gain0_mode
  :field uhf_radio_params_gain_mode_gain1_mode: packet.payload.uhf_radio_params_gain_mode_gain1_mode
  :field uhf_radio_params_gain_agc0_target: packet.payload.uhf_radio_params_gain_agc0_target
  :field uhf_radio_params_gain_gain0: packet.payload.uhf_radio_params_gain_gain0
  :field uhf_radio_params_gain_agc1_avg: packet.payload.uhf_radio_params_gain_agc1_avg
  :field uhf_radio_params_gain_agc1_input: packet.payload.uhf_radio_params_gain_agc1_input
  :field uhf_radio_params_gain_agc1_target: packet.payload.uhf_radio_params_gain_agc1_target
  :field uhf_radio_params_gain_gain1: packet.payload.uhf_radio_params_gain_gain1
  :field uhf_radio_params_tx_modulation: packet.payload.uhf_radio_params_tx_modulation
  :field uhf_radio_params_rx_modulation: packet.payload.uhf_radio_params_rx_modulation
  :field uhf_radio_params_tx_fsk_conf_rate: packet.payload.uhf_radio_params_tx_fsk_conf_rate
  :field uhf_radio_params_tx_fsk_conf_mod_index: packet.payload.uhf_radio_params_tx_fsk_conf_mod_index
  :field uhf_radio_params_tx_fsk_conf_shaping: packet.payload.uhf_radio_params_tx_fsk_conf_shaping
  :field uhf_radio_params_rx_fsk_conf_rate: packet.payload.uhf_radio_params_rx_fsk_conf_rate
  :field uhf_radio_params_rx_fsk_conf_mod_index: packet.payload.uhf_radio_params_rx_fsk_conf_mod_index
  :field uhf_radio_params_radio_en: packet.payload.uhf_radio_params_radio_en
  :field uhf_radio_params_trx_turnaround_time_ms: packet.payload.uhf_radio_params_trx_turnaround_time_ms
  :field uhf_radio_params_rx_on_secs: packet.payload.uhf_radio_params_rx_on_secs
  :field uhf_radio_params_rx_off_secs: packet.payload.uhf_radio_params_rx_off_secs
  :field sband_radio_params_tx_freq: packet.payload.sband_radio_params_tx_freq
  :field sband_radio_params_rx_freq: packet.payload.sband_radio_params_rx_freq
  :field sband_radio_params_tx_en: packet.payload.sband_radio_params_tx_en
  :field sband_radio_params_tx_gain: packet.payload.sband_radio_params_tx_gain
  :field sband_radio_params_rffe_params_rx_range_min: packet.payload.sband_radio_params_rffe_params_rx_range_min
  :field sband_radio_params_rffe_params_rx_range_max: packet.payload.sband_radio_params_rffe_params_rx_range_max
  :field sband_radio_params_rffe_params_tx_range_min: packet.payload.sband_radio_params_rffe_params_tx_range_min
  :field sband_radio_params_rffe_params_tx_range_max: packet.payload.sband_radio_params_rffe_params_tx_range_max
  :field sband_radio_params_rffe_params_agc0_range_min: packet.payload.sband_radio_params_rffe_params_agc0_range_min
  :field sband_radio_params_rffe_params_agc0_range_max: packet.payload.sband_radio_params_rffe_params_agc0_range_max
  :field sband_radio_params_rffe_params_gain0_range_min: packet.payload.sband_radio_params_rffe_params_gain0_range_min
  :field sband_radio_params_rffe_params_gain0_range_max: packet.payload.sband_radio_params_rffe_params_gain0_range_max
  :field sband_radio_params_rffe_params_agc0_calib_slope: packet.payload.sband_radio_params_rffe_params_agc0_calib_slope
  :field sband_radio_params_rffe_params_agc0_calib_intrcpt: packet.payload.sband_radio_params_rffe_params_agc0_calib_intrcpt
  :field sband_radio_params_rffe_params_gain0_calib_slope: packet.payload.sband_radio_params_rffe_params_gain0_calib_slope
  :field sband_radio_params_rffe_params_gain0_calib_intrcpt: packet.payload.sband_radio_params_rffe_params_gain0_calib_intrcpt
  :field sband_radio_params_filter: packet.payload.sband_radio_params_filter
  :field sband_radio_params_gain_mode_gain0_mode: packet.payload.sband_radio_params_gain_mode_gain0_mode
  :field sband_radio_params_gain_mode_gain1_mode: packet.payload.sband_radio_params_gain_mode_gain1_mode
  :field sband_radio_params_gain_agc0_target: packet.payload.sband_radio_params_gain_agc0_target
  :field sband_radio_params_gain_gain0: packet.payload.sband_radio_params_gain_gain0
  :field sband_radio_params_gain_agc1_avg: packet.payload.sband_radio_params_gain_agc1_avg
  :field sband_radio_params_gain_agc1_input: packet.payload.sband_radio_params_gain_agc1_input
  :field sband_radio_params_gain_agc1_target: packet.payload.sband_radio_params_gain_agc1_target
  :field sband_radio_params_gain_gain1: packet.payload.sband_radio_params_gain_gain1
  :field sband_radio_params_tx_modulation: packet.payload.sband_radio_params_tx_modulation
  :field sband_radio_params_rx_modulation: packet.payload.sband_radio_params_rx_modulation
  :field sband_radio_params_tx_fsk_conf_rate: packet.payload.sband_radio_params_tx_fsk_conf_rate
  :field sband_radio_params_tx_fsk_conf_mod_index: packet.payload.sband_radio_params_tx_fsk_conf_mod_index
  :field sband_radio_params_tx_fsk_conf_shaping: packet.payload.sband_radio_params_tx_fsk_conf_shaping
  :field sband_radio_params_rx_fsk_conf_rate: packet.payload.sband_radio_params_rx_fsk_conf_rate
  :field sband_radio_params_rx_fsk_conf_mod_index: packet.payload.sband_radio_params_rx_fsk_conf_mod_index
  :field sband_radio_params_radio_en: packet.payload.sband_radio_params_radio_en
  :field sband_radio_params_trx_turnaround_time_ms: packet.payload.sband_radio_params_trx_turnaround_time_ms
  :field sband_radio_params_rx_on_secs: packet.payload.sband_radio_params_rx_on_secs
  :field sband_radio_params_rx_off_secs: packet.payload.sband_radio_params_rx_off_secs
  :field thermal_monitor_params_uhf_shutdown_temperature: packet.payload.thermal_monitor_params_uhf_shutdown_temperature
  :field thermal_monitor_params_uhf_enable_temperature: packet.payload.thermal_monitor_params_uhf_enable_temperature
  :field thermal_monitor_params_sband_shutdown_temperature: packet.payload.thermal_monitor_params_sband_shutdown_temperature
  :field thermal_monitor_params_sband_enable_temperature: packet.payload.thermal_monitor_params_sband_enable_temperature
  :field thermal_monitor_params_pcb_shutdown_temperature: packet.payload.thermal_monitor_params_pcb_shutdown_temperature
  :field thermal_monitor_params_pcb_enable_temperature: packet.payload.thermal_monitor_params_pcb_enable_temperature
  :field thermal_monitor_params_min_valid_temperature: packet.payload.thermal_monitor_params_min_valid_temperature
  :field thermal_monitor_params_max_valid_temperature: packet.payload.thermal_monitor_params_max_valid_temperature
  :field timestamp_time_src: packet.payload.ring_buffer_log_result_timestamp_time_src
  :field timestamp_time_ms: packet.payload.ring_buffer_log_result_timestamp_time_ms
  :field log: packet.payload.ring_buffer_log_result_log
  :field session: packet.payload.ota_response_session
  :field status: packet.payload.ota_response_status
  :field ack: packet.payload.ota_response_ack
  :field ota_session_info_session: packet.payload.ota_session_info_session
  :field ota_session_info_destination: packet.payload.ota_session_info_destination
  :field ota_session_info_slot: packet.payload.ota_session_info_slot
  :field ota_session_info_active: packet.payload.ota_session_info_active
  :field ota_session_info_applied: packet.payload.ota_session_info_applied
  :field ota_session_info_total_size: packet.payload.ota_session_info_total_size
  :field ota_session_info_ack: packet.payload.ota_session_info_ack
  :field ota_session_info_time_src: packet.payload.ota_session_info_time_src
  :field ota_session_info_time_tm_sec: packet.payload.ota_session_info_time_tm_sec
  :field ota_session_info_time_tm_min: packet.payload.ota_session_info_time_tm_min
  :field ota_session_info_time_tm_hour: packet.payload.ota_session_info_time_tm_hour
  :field ota_session_info_time_tm_mday: packet.payload.ota_session_info_time_tm_mday
  :field ota_session_info_time_tm_mon: packet.payload.ota_session_info_time_tm_mon
  :field ota_session_info_time_tm_year: packet.payload.ota_session_info_time_tm_year
  :field ota_session_info_time_tm_wday: packet.payload.ota_session_info_time_tm_wday
  :field ota_session_info_time_tm_yday: packet.payload.ota_session_info_time_tm_yday
  :field ota_session_info_time_tm_isdst: packet.payload.ota_session_info_time_tm_isdst
  :field ota_session_name: packet.payload.ota_session_name
  :field iidiode_out: packet.payload.iidiode_out
  :field vidiode_out: packet.payload.vidiode_out
  :field i3v3_drw: packet.payload.i3v3_drw
  :field i5v_drw: packet.payload.i5v_drw
  :field ipcm12v: packet.payload.ipcm12v
  :field vpcm12v: packet.payload.vpcm12v
  :field ipcmbatv: packet.payload.ipcmbatv
  :field vpcmbatv: packet.payload.vpcmbatv
  :field ipcm5v: packet.payload.ipcm5v
  :field vpcm5v: packet.payload.vpcm5v
  :field ipcm3v3: packet.payload.ipcm3v3
  :field vpcm3v3: packet.payload.vpcm3v3
  :field vsw4: packet.payload.vsw4
  :field isw4: packet.payload.isw4
  :field vsw5: packet.payload.vsw5
  :field isw5: packet.payload.isw5
  :field vsw6: packet.payload.vsw6
  :field isw6: packet.payload.isw6
  :field vsw7: packet.payload.vsw7
  :field isw7: packet.payload.isw7
  :field vsw8: packet.payload.vsw8
  :field isw8: packet.payload.isw8
  :field vsw9: packet.payload.vsw9
  :field isw9: packet.payload.isw9
  :field vsw10: packet.payload.vsw10
  :field isw10: packet.payload.isw10
  :field tbrd: packet.payload.tbrd
  :field vbcr1: packet.payload.vbcr1
  :field ibcr1a: packet.payload.ibcr1a
  :field ibcr1b: packet.payload.ibcr1b
  :field tbcr1a: packet.payload.tbcr1a
  :field tbcr1b: packet.payload.tbcr1b
  :field vbcr2: packet.payload.vbcr2
  :field ibcr2a: packet.payload.ibcr2a
  :field ibcr2b: packet.payload.ibcr2b
  :field tbcr2a: packet.payload.tbcr2a
  :field tbcr2b: packet.payload.tbcr2b
  :field vbcr3: packet.payload.vbcr3
  :field ibcr3a: packet.payload.ibcr3a
  :field ibcr3b: packet.payload.ibcr3b
  :field tbcr3a: packet.payload.tbcr3a
  :field tbcr3b: packet.payload.tbcr3b
  :field vbcr4: packet.payload.vbcr4
  :field ibcr4a: packet.payload.ibcr4a
  :field ibcr4b: packet.payload.ibcr4b
  :field tbcr4a: packet.payload.tbcr4a
  :field tbcr4b: packet.payload.tbcr4b
  :field vbcr5: packet.payload.vbcr5
  :field ibcr5a: packet.payload.ibcr5a
  :field ibcr5b: packet.payload.ibcr5b
  :field tbcr5a: packet.payload.tbcr5a
  :field tbcr5b: packet.payload.tbcr5b
  :field vbcr6: packet.payload.vbcr6
  :field ibcr6a: packet.payload.ibcr6a
  :field ibcr6b: packet.payload.ibcr6b
  :field tbcr6a: packet.payload.tbcr6a
  :field tbcr6b: packet.payload.tbcr6b
  :field vbcr7: packet.payload.vbcr7
  :field ibcr7a: packet.payload.ibcr7a
  :field ibcr7b: packet.payload.ibcr7b
  :field tbcr7a: packet.payload.tbcr7a
  :field tbcr7b: packet.payload.tbcr7b
  :field vbcr8: packet.payload.vbcr8
  :field ibcr8a: packet.payload.ibcr8a
  :field ibcr8b: packet.payload.ibcr8b
  :field tbcr8a: packet.payload.tbcr8a
  :field tbcr8b: packet.payload.tbcr8b
  :field vbcr9: packet.payload.vbcr9
  :field ibcr9a: packet.payload.ibcr9a
  :field ibcr9b: packet.payload.ibcr9b
  :field tbcr9a: packet.payload.tbcr9a
  :field tbcr9b: packet.payload.tbcr9b
  :field tlm_tbrd_db: packet.payload.tlm_tbrd_db
  :field eps_board_status: packet.payload.eps_board_status
  :field eps_last_error: packet.payload.eps_last_error
  :field eps_version: packet.payload.eps_version
  :field eps_checksum: packet.payload.eps_checksum
  :field eps_revision: packet.payload.eps_revision
  :field eps_communications_watchdog_period: packet.payload.eps_communications_watchdog_period
  :field eps_number_of_brownout_resets: packet.payload.eps_number_of_brownout_resets
  :field eps_number_of_auto_software_resets: packet.payload.eps_number_of_auto_software_resets
  :field eps_number_of_manual_resets: packet.payload.eps_number_of_manual_resets
  :field eps_number_of_comms_wdt_resets: packet.payload.eps_number_of_comms_wdt_resets
  :field eps_actual_state_of_all_pdms: packet.payload.eps_actual_state_of_all_pdms
  :field eps_expected_state_of_all_pdms: packet.payload.eps_expected_state_of_all_pdms
  :field eps_initial_state_of_all_pdms: packet.payload.eps_initial_state_of_all_pdms
  :field eps_pdm_4_actual_status: packet.payload.eps_pdm_4_actual_status
  :field eps_pdm_4_timer_limit: packet.payload.eps_pdm_4_timer_limit
  :field eps_pdm_4_current_timer_value: packet.payload.eps_pdm_4_current_timer_value
  :field eps_pdm_5_actual_status: packet.payload.eps_pdm_5_actual_status
  :field eps_pdm_5_timer_limit: packet.payload.eps_pdm_5_timer_limit
  :field eps_pdm_5_current_timer_value: packet.payload.eps_pdm_5_current_timer_value
  :field eps_pdm_6_actual_status: packet.payload.eps_pdm_6_actual_status
  :field eps_pdm_6_timer_limit: packet.payload.eps_pdm_6_timer_limit
  :field eps_pdm_6_current_timer_value: packet.payload.eps_pdm_6_current_timer_value
  :field eps_pdm_7_actual_status: packet.payload.eps_pdm_7_actual_status
  :field eps_pdm_7_timer_limit: packet.payload.eps_pdm_7_timer_limit
  :field eps_pdm_7_current_timer_value: packet.payload.eps_pdm_7_current_timer_value
  :field eps_pdm_8_actual_status: packet.payload.eps_pdm_8_actual_status
  :field eps_pdm_8_timer_limit: packet.payload.eps_pdm_8_timer_limit
  :field eps_pdm_8_current_timer_value: packet.payload.eps_pdm_8_current_timer_value
  :field eps_pdm_9_actual_status: packet.payload.eps_pdm_9_actual_status
  :field eps_pdm_9_timer_limit: packet.payload.eps_pdm_9_timer_limit
  :field eps_pdm_9_current_timer_value: packet.payload.eps_pdm_9_current_timer_value
  :field eps_pdm_10_actual_status: packet.payload.eps_pdm_10_actual_status
  :field eps_pdm_10_timer_limit: packet.payload.eps_pdm_10_timer_limit
  :field eps_pdm_10_current_timer_value: packet.payload.eps_pdm_10_current_timer_value
  :field eps_state: packet.payload.eps_state
  :field eps_error_code: packet.payload.eps_error_code
  :field adcs_state: packet.payload.adcs_state
  :field adcs_error_code: packet.payload.adcs_error_code
  :field gnss_state: packet.payload.gnss_state
  :field gnss_error_code: packet.payload.gnss_error_code
  :field clk_tree_state: packet.payload.clk_tree_state
  :field clk_tree_error_code: packet.payload.clk_tree_error_code
  :field gnss_eth_state: packet.payload.gnss_eth_state
  :field gnss_eth_error_code: packet.payload.gnss_eth_error_code
  :field payload_state: packet.payload.payload_state
  :field payload_error_code: packet.payload.payload_error_code
  :field bat_board_status: packet.payload.bat_board_status
  :field bat_last_error: packet.payload.bat_last_error
  :field bat_version: packet.payload.bat_version
  :field bat_checksum: packet.payload.bat_checksum
  :field bat_number_of_brownout_resets: packet.payload.bat_number_of_brownout_resets
  :field bat_number_of_auto_software_resets: packet.payload.bat_number_of_auto_software_resets
  :field bat_number_of_manual_resets: packet.payload.bat_number_of_manual_resets
  :field bat_heater_controller_status: packet.payload.bat_heater_controller_status
  :field bat_vbat: packet.payload.bat_vbat
  :field bat_ibat: packet.payload.bat_ibat
  :field bat_idirbat: packet.payload.bat_idirbat
  :field bat_tbrd: packet.payload.bat_tbrd
  :field bat_ipcm5v: packet.payload.bat_ipcm5v
  :field bat_vpcm5v: packet.payload.bat_vpcm5v
  :field bat_ipcm3v3: packet.payload.bat_ipcm3v3
  :field bat_vpcm3v3: packet.payload.bat_vpcm3v3
  :field bat_tbat1: packet.payload.bat_tbat1
  :field bat_hbat1: packet.payload.bat_hbat1
  :field bat_tbat2: packet.payload.bat_tbat2
  :field bat_hbat2: packet.payload.bat_hbat2
  :field bat_tbat3: packet.payload.bat_tbat3
  :field bat_hbat3: packet.payload.bat_hbat3
  :field bat_tbat4: packet.payload.bat_tbat4
  :field bat_hbat4: packet.payload.bat_hbat4
  :field adcs_cubesense_mcu_current: packet.payload.adcs_cubesense_mcu_current
  :field adcs_cubesense_mcu_voltage: packet.payload.adcs_cubesense_mcu_voltage
  :field adcs_cubesense_mcu_temperature: packet.payload.adcs_cubesense_mcu_temperature
  :field adcs_cubesense_cam_current: packet.payload.adcs_cubesense_cam_current
  :field adcs_cubesense_sram_current: packet.payload.adcs_cubesense_sram_current
  :field adcs_cubesense_cam_max_current: packet.payload.adcs_cubesense_cam_max_current
  :field adcs_cubesense_sram_max_current: packet.payload.adcs_cubesense_sram_max_current
  :field adcs_cubesense_cam_overcurrent: packet.payload.adcs_cubesense_cam_overcurrent
  :field adcs_cubesense_sram_overcurrent: packet.payload.adcs_cubesense_sram_overcurrent
  :field adcs_cubesense_cam_light_threshold: packet.payload.adcs_cubesense_cam_light_threshold
  :field adcs_cubesense_cam_auto_adjust: packet.payload.adcs_cubesense_cam_auto_adjust
  :field adcs_cubesense_cam_exposure: packet.payload.adcs_cubesense_cam_exposure
  :field adcs_cubesense_cam_agc: packet.payload.adcs_cubesense_cam_agc
  :field adcs_cubesense_cam_blue_gain: packet.payload.adcs_cubesense_cam_blue_gain
  :field adcs_cubesense_cam_red_gain: packet.payload.adcs_cubesense_cam_red_gain
  :field adcs_cubecomputer_selected_nodes_wheels: packet.payload.adcs_cubecomputer_selected_nodes_wheels
  :field adcs_cubecomputer_selected_nodes_mag: packet.payload.adcs_cubecomputer_selected_nodes_mag
  :field adcs_cubecomputer_selected_nodes_fss: packet.payload.adcs_cubecomputer_selected_nodes_fss
  :field adcs_cubecomputer_selected_nodes_gyro: packet.payload.adcs_cubecomputer_selected_nodes_gyro
  :field adcs_cubecomputer_selected_nodes_gnss: packet.payload.adcs_cubecomputer_selected_nodes_gnss
  :field adcs_pwr_rwl0: packet.payload.adcs_pwr_rwl0
  :field adcs_pwr_rwl1: packet.payload.adcs_pwr_rwl1
  :field adcs_pwr_rwl2: packet.payload.adcs_pwr_rwl2
  :field adcs_pwr_mag0: packet.payload.adcs_pwr_mag0
  :field adcs_pwr_gyro0: packet.payload.adcs_pwr_gyro0
  :field adcs_pwr_gyro1: packet.payload.adcs_pwr_gyro1
  :field adcs_pwr_fss0: packet.payload.adcs_pwr_fss0
  :field adcs_cubecomputer_port_diagnostics_global_error_code: packet.payload.adcs_cubecomputer_port_diagnostics_global_error_code
  :field adcs_cubecomputer_port_diagnostics_none_expected: packet.payload.adcs_cubecomputer_port_diagnostics_none_expected
  :field adcs_cubecomputer_port_diagnostics_none_discovered_error: packet.payload.adcs_cubecomputer_port_diagnostics_none_discovered_error
  :field adcs_cubecomputer_port_diagnostics_expected_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_expected_match_error
  :field adcs_cubecomputer_port_diagnostics_addr_assign_error: packet.payload.adcs_cubecomputer_port_diagnostics_addr_assign_error
  :field adcs_cubecomputer_port_diagnostics_abstract_type_error: packet.payload.adcs_cubecomputer_port_diagnostics_abstract_type_error
  :field adcs_cubecomputer_port_diagnostics_config_persist_error: packet.payload.adcs_cubecomputer_port_diagnostics_config_persist_error
  :field adcs_cubecomputer_port_diagnostics_sensor4_error_code: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_error_code
  :field adcs_cubecomputer_port_diagnostics_sensor4_unexpected_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_unexpected_error
  :field adcs_cubecomputer_port_diagnostics_sensor4_comms_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_comms_error
  :field adcs_cubecomputer_port_diagnostics_sensor4_node_type_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_node_type_match_error
  :field adcs_cubecomputer_port_diagnostics_sensor4_serial_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_serial_match_error
  :field adcs_cubecomputer_port_diagnostics_sensor4_addr_assign_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_addr_assign_error
  :field adcs_cubecomputer_port_diagnostics_sensor4_abstract_type_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_abstract_type_error
  :field adcs_cubecomputer_port_diagnostics_sensor4_serial_resolve_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor4_serial_resolve_error
  :field adcs_cubecomputer_port_diagnostics_sensor8_error_code: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_error_code
  :field adcs_cubecomputer_port_diagnostics_sensor8_unexpected_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_unexpected_error
  :field adcs_cubecomputer_port_diagnostics_sensor8_comms_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_comms_error
  :field adcs_cubecomputer_port_diagnostics_sensor8_node_type_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_node_type_match_error
  :field adcs_cubecomputer_port_diagnostics_sensor8_serial_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_serial_match_error
  :field adcs_cubecomputer_port_diagnostics_sensor8_addr_assign_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_addr_assign_error
  :field adcs_cubecomputer_port_diagnostics_sensor8_abstract_type_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_abstract_type_error
  :field adcs_cubecomputer_port_diagnostics_sensor8_serial_resolve_error: packet.payload.adcs_cubecomputer_port_diagnostics_sensor8_serial_resolve_error
  :field adcs_cubecomputer_port_diagnostics_wheel1_error_code: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_error_code
  :field adcs_cubecomputer_port_diagnostics_wheel1_unexpected_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_unexpected_error
  :field adcs_cubecomputer_port_diagnostics_wheel1_comms_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_comms_error
  :field adcs_cubecomputer_port_diagnostics_wheel1_node_type_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_node_type_match_error
  :field adcs_cubecomputer_port_diagnostics_wheel1_serial_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_serial_match_error
  :field adcs_cubecomputer_port_diagnostics_wheel1_addr_assign_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_addr_assign_error
  :field adcs_cubecomputer_port_diagnostics_wheel1_abstract_type_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_abstract_type_error
  :field adcs_cubecomputer_port_diagnostics_wheel1_serial_resolve_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel1_serial_resolve_error
  :field adcs_cubecomputer_port_diagnostics_wheel2_error_code: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_error_code
  :field adcs_cubecomputer_port_diagnostics_wheel2_unexpected_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_unexpected_error
  :field adcs_cubecomputer_port_diagnostics_wheel2_comms_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_comms_error
  :field adcs_cubecomputer_port_diagnostics_wheel2_node_type_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_node_type_match_error
  :field adcs_cubecomputer_port_diagnostics_wheel2_serial_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_serial_match_error
  :field adcs_cubecomputer_port_diagnostics_wheel2_addr_assign_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_addr_assign_error
  :field adcs_cubecomputer_port_diagnostics_wheel2_abstract_type_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_abstract_type_error
  :field adcs_cubecomputer_port_diagnostics_wheel2_serial_resolve_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel2_serial_resolve_error
  :field adcs_cubecomputer_port_diagnostics_wheel3_error_code: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_error_code
  :field adcs_cubecomputer_port_diagnostics_wheel3_unexpected_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_unexpected_error
  :field adcs_cubecomputer_port_diagnostics_wheel3_comms_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_comms_error
  :field adcs_cubecomputer_port_diagnostics_wheel3_node_type_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_node_type_match_error
  :field adcs_cubecomputer_port_diagnostics_wheel3_serial_match_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_serial_match_error
  :field adcs_cubecomputer_port_diagnostics_wheel3_addr_assign_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_addr_assign_error
  :field adcs_cubecomputer_port_diagnostics_wheel3_abstract_type_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_abstract_type_error
  :field adcs_cubecomputer_port_diagnostics_wheel3_serial_resolve_error: packet.payload.adcs_cubecomputer_port_diagnostics_wheel3_serial_resolve_error
  :field adcs_cubecomputer_mag_mcu_temp: packet.payload.adcs_cubecomputer_mag_mcu_temp
  :field adcs_cubecomputer_mag_mcu_current: packet.payload.adcs_cubecomputer_mag_mcu_current
  :field adcs_cubecomputer_mag_mcu_voltage: packet.payload.adcs_cubecomputer_mag_mcu_voltage
  :field adcs_cubecomputer_mag_primary_temp: packet.payload.adcs_cubecomputer_mag_primary_temp
  :field adcs_cubecomputer_mag_red_temp: packet.payload.adcs_cubecomputer_mag_red_temp
  :field adcs_cubecomputer_gnss_uart_bytes_recv: packet.payload.adcs_cubecomputer_gnss_uart_bytes_recv
  :field adcs_cubecomputer_gnss_uart_error_flags: packet.payload.adcs_cubecomputer_gnss_uart_error_flags
  :field adcs_cubecomputer_gnss_secs: packet.payload.adcs_cubecomputer_gnss_secs
  :field adcs_cubecomputer_gnss_nsecs: packet.payload.adcs_cubecomputer_gnss_nsecs
  :field adcs_cubecomputer_gnss_pos_ecef_x: packet.payload.adcs_cubecomputer_gnss_pos_ecef_x
  :field adcs_cubecomputer_gnss_pos_ecef_y: packet.payload.adcs_cubecomputer_gnss_pos_ecef_y
  :field adcs_cubecomputer_gnss_pos_ecef_z: packet.payload.adcs_cubecomputer_gnss_pos_ecef_z
  :field adcs_cubecomputer_gnss_vel_ecef_x: packet.payload.adcs_cubecomputer_gnss_vel_ecef_x
  :field adcs_cubecomputer_gnss_vel_ecef_y: packet.payload.adcs_cubecomputer_gnss_vel_ecef_y
  :field adcs_cubecomputer_gnss_vel_ecef_z: packet.payload.adcs_cubecomputer_gnss_vel_ecef_z
  :field adcs_cubecomputer_gnss_gnss_secs: packet.payload.adcs_cubecomputer_gnss_gnss_secs
  :field adcs_cubecomputer_gnss_gnss_nsecs: packet.payload.adcs_cubecomputer_gnss_gnss_nsecs
  :field adcs_cubecomputer_gnss_valid: packet.payload.adcs_cubecomputer_gnss_valid
  :field antenna_tcc_uhf_gpio_deploy_period_secs: packet.payload.telemetry_mission_settings_antenna_tcc_uhf_gpio_deploy_period_secs
  :field antenna_tcc_uhf_eps_deploy_period_secs: packet.payload.telemetry_mission_settings_antenna_tcc_uhf_eps_deploy_period_secs
  :field antenna_payload_uhf_eps_deploy_period_secs: packet.payload.telemetry_mission_settings_antenna_payload_uhf_eps_deploy_period_secs
  :field solar_panels_deploy_period_secs: packet.payload.telemetry_mission_settings_solar_panels_deploy_period_secs
  :field uhf_tlm_period_secs: packet.payload.telemetry_mission_settings_uhf_tlm_period_secs
  :field sband_tlm_period_secs: packet.payload.telemetry_mission_settings_sband_tlm_period_secs
  :field satellite_commissioned: packet.payload.telemetry_mission_settings_satellite_commissioned
  :field adcs_wheel_x_tlm_health_current: packet.payload.adcs_wheel_x_tlm_health_current
  :field adcs_wheel_x_tlm_health_voltage: packet.payload.adcs_wheel_x_tlm_health_voltage
  :field adcs_wheel_x_tlm_health_driver_voltage: packet.payload.adcs_wheel_x_tlm_health_driver_voltage
  :field adcs_wheel_x_tlm_health_digital_current: packet.payload.adcs_wheel_x_tlm_health_digital_current
  :field adcs_wheel_x_tlm_health_mcu_temperature: packet.payload.adcs_wheel_x_tlm_health_mcu_temperature
  :field adcs_wheel_x_tlm_health_wdg_cnt_0: packet.payload.adcs_wheel_x_tlm_health_wdg_cnt_0
  :field adcs_wheel_x_tlm_health_wdg_cnt_1: packet.payload.adcs_wheel_x_tlm_health_wdg_cnt_1
  :field adcs_wheel_x_tlm_health_wdg_cnt_2: packet.payload.adcs_wheel_x_tlm_health_wdg_cnt_2
  :field adcs_wheel_x_tlm_health_wdg_cnt_3: packet.payload.adcs_wheel_x_tlm_health_wdg_cnt_3
  :field adcs_wheel_x_tlm_health_wdg_cnt_4: packet.payload.adcs_wheel_x_tlm_health_wdg_cnt_4
  :field adcs_wheel_x_tlm_tlm_speed: packet.payload.adcs_wheel_x_tlm_tlm_speed
  :field adcs_wheel_x_tlm_tlm_speed_backup: packet.payload.adcs_wheel_x_tlm_tlm_speed_backup
  :field adcs_wheel_x_tlm_tlm_speed_ref: packet.payload.adcs_wheel_x_tlm_tlm_speed_ref
  :field adcs_wheel_x_tlm_tlm_battery_current: packet.payload.adcs_wheel_x_tlm_tlm_battery_current
  :field adcs_wheel_x_tlm_tlm_position: packet.payload.adcs_wheel_x_tlm_tlm_position
  :field adcs_wheel_x_tlm_tlm_distance_ref: packet.payload.adcs_wheel_x_tlm_tlm_distance_ref
  :field adcs_wheel_x_tlm_tlm_torque: packet.payload.adcs_wheel_x_tlm_tlm_torque
  :field adcs_wheel_x_tlm_tlm_coil_current: packet.payload.adcs_wheel_x_tlm_tlm_coil_current
  :field adcs_wheel_x_tlm_tlm_stator_temp: packet.payload.adcs_wheel_x_tlm_tlm_stator_temp
  :field adcs_wheel_x_tlm_tlm_ctrl_mode: packet.payload.adcs_wheel_x_tlm_tlm_ctrl_mode
  :field adcs_wheel_x_tlm_tlm_data_error_state: packet.payload.adcs_wheel_x_tlm_tlm_data_error_state
  :field adcs_wheel_x_tlm_tlm_pos_error_state: packet.payload.adcs_wheel_x_tlm_tlm_pos_error_state
  :field adcs_wheel_x_tlm_tlm_torque_error_state: packet.payload.adcs_wheel_x_tlm_tlm_torque_error_state
  :field adcs_wheel_x_tlm_tlm_status_invalid_telemetry: packet.payload.adcs_wheel_x_tlm_tlm_status_invalid_telemetry
  :field adcs_wheel_x_tlm_tlm_status_invalid_telecommand: packet.payload.adcs_wheel_x_tlm_tlm_status_invalid_telecommand
  :field adcs_wheel_x_tlm_tlm_status_encoder_error: packet.payload.adcs_wheel_x_tlm_tlm_status_encoder_error
  :field adcs_wheel_x_tlm_tlm_status_uart_error: packet.payload.adcs_wheel_x_tlm_tlm_status_uart_error
  :field adcs_wheel_x_tlm_tlm_status_i2c_error: packet.payload.adcs_wheel_x_tlm_tlm_status_i2c_error
  :field adcs_wheel_x_tlm_tlm_status_can_error: packet.payload.adcs_wheel_x_tlm_tlm_status_can_error
  :field adcs_wheel_x_tlm_tlm_status_config_error: packet.payload.adcs_wheel_x_tlm_tlm_status_config_error
  :field adcs_wheel_x_tlm_tlm_status_speed_error: packet.payload.adcs_wheel_x_tlm_tlm_status_speed_error
  :field adcs_wheel_y_tlm_health_current: packet.payload.adcs_wheel_y_tlm_health_current
  :field adcs_wheel_y_tlm_health_voltage: packet.payload.adcs_wheel_y_tlm_health_voltage
  :field adcs_wheel_y_tlm_health_driver_voltage: packet.payload.adcs_wheel_y_tlm_health_driver_voltage
  :field adcs_wheel_y_tlm_health_digital_current: packet.payload.adcs_wheel_y_tlm_health_digital_current
  :field adcs_wheel_y_tlm_health_mcu_temperature: packet.payload.adcs_wheel_y_tlm_health_mcu_temperature
  :field adcs_wheel_y_tlm_health_wdg_cnt_0: packet.payload.adcs_wheel_y_tlm_health_wdg_cnt_0
  :field adcs_wheel_y_tlm_health_wdg_cnt_1: packet.payload.adcs_wheel_y_tlm_health_wdg_cnt_1
  :field adcs_wheel_y_tlm_health_wdg_cnt_2: packet.payload.adcs_wheel_y_tlm_health_wdg_cnt_2
  :field adcs_wheel_y_tlm_health_wdg_cnt_3: packet.payload.adcs_wheel_y_tlm_health_wdg_cnt_3
  :field adcs_wheel_y_tlm_health_wdg_cnt_4: packet.payload.adcs_wheel_y_tlm_health_wdg_cnt_4
  :field adcs_wheel_y_tlm_tlm_speed: packet.payload.adcs_wheel_y_tlm_tlm_speed
  :field adcs_wheel_y_tlm_tlm_speed_backup: packet.payload.adcs_wheel_y_tlm_tlm_speed_backup
  :field adcs_wheel_y_tlm_tlm_speed_ref: packet.payload.adcs_wheel_y_tlm_tlm_speed_ref
  :field adcs_wheel_y_tlm_tlm_battery_current: packet.payload.adcs_wheel_y_tlm_tlm_battery_current
  :field adcs_wheel_y_tlm_tlm_position: packet.payload.adcs_wheel_y_tlm_tlm_position
  :field adcs_wheel_y_tlm_tlm_distance_ref: packet.payload.adcs_wheel_y_tlm_tlm_distance_ref
  :field adcs_wheel_y_tlm_tlm_torque: packet.payload.adcs_wheel_y_tlm_tlm_torque
  :field adcs_wheel_y_tlm_tlm_coil_current: packet.payload.adcs_wheel_y_tlm_tlm_coil_current
  :field adcs_wheel_y_tlm_tlm_stator_temp: packet.payload.adcs_wheel_y_tlm_tlm_stator_temp
  :field adcs_wheel_y_tlm_tlm_ctrl_mode: packet.payload.adcs_wheel_y_tlm_tlm_ctrl_mode
  :field adcs_wheel_y_tlm_tlm_data_error_state: packet.payload.adcs_wheel_y_tlm_tlm_data_error_state
  :field adcs_wheel_y_tlm_tlm_pos_error_state: packet.payload.adcs_wheel_y_tlm_tlm_pos_error_state
  :field adcs_wheel_y_tlm_tlm_torque_error_state: packet.payload.adcs_wheel_y_tlm_tlm_torque_error_state
  :field adcs_wheel_y_tlm_tlm_status_invalid_telemetry: packet.payload.adcs_wheel_y_tlm_tlm_status_invalid_telemetry
  :field adcs_wheel_y_tlm_tlm_status_invalid_telecommand: packet.payload.adcs_wheel_y_tlm_tlm_status_invalid_telecommand
  :field adcs_wheel_y_tlm_tlm_status_encoder_error: packet.payload.adcs_wheel_y_tlm_tlm_status_encoder_error
  :field adcs_wheel_y_tlm_tlm_status_uart_error: packet.payload.adcs_wheel_y_tlm_tlm_status_uart_error
  :field adcs_wheel_y_tlm_tlm_status_i2c_error: packet.payload.adcs_wheel_y_tlm_tlm_status_i2c_error
  :field adcs_wheel_y_tlm_tlm_status_can_error: packet.payload.adcs_wheel_y_tlm_tlm_status_can_error
  :field adcs_wheel_y_tlm_tlm_status_config_error: packet.payload.adcs_wheel_y_tlm_tlm_status_config_error
  :field adcs_wheel_y_tlm_tlm_status_speed_error: packet.payload.adcs_wheel_y_tlm_tlm_status_speed_error
  :field adcs_wheel_z_tlm_health_current: packet.payload.adcs_wheel_z_tlm_health_current
  :field adcs_wheel_z_tlm_health_voltage: packet.payload.adcs_wheel_z_tlm_health_voltage
  :field adcs_wheel_z_tlm_health_driver_voltage: packet.payload.adcs_wheel_z_tlm_health_driver_voltage
  :field adcs_wheel_z_tlm_health_digital_current: packet.payload.adcs_wheel_z_tlm_health_digital_current
  :field adcs_wheel_z_tlm_health_mcu_temperature: packet.payload.adcs_wheel_z_tlm_health_mcu_temperature
  :field adcs_wheel_z_tlm_health_wdg_cnt_0: packet.payload.adcs_wheel_z_tlm_health_wdg_cnt_0
  :field adcs_wheel_z_tlm_health_wdg_cnt_1: packet.payload.adcs_wheel_z_tlm_health_wdg_cnt_1
  :field adcs_wheel_z_tlm_health_wdg_cnt_2: packet.payload.adcs_wheel_z_tlm_health_wdg_cnt_2
  :field adcs_wheel_z_tlm_health_wdg_cnt_3: packet.payload.adcs_wheel_z_tlm_health_wdg_cnt_3
  :field adcs_wheel_z_tlm_health_wdg_cnt_4: packet.payload.adcs_wheel_z_tlm_health_wdg_cnt_4
  :field adcs_wheel_z_tlm_tlm_speed: packet.payload.adcs_wheel_z_tlm_tlm_speed
  :field adcs_wheel_z_tlm_tlm_speed_backup: packet.payload.adcs_wheel_z_tlm_tlm_speed_backup
  :field adcs_wheel_z_tlm_tlm_speed_ref: packet.payload.adcs_wheel_z_tlm_tlm_speed_ref
  :field adcs_wheel_z_tlm_tlm_battery_current: packet.payload.adcs_wheel_z_tlm_tlm_battery_current
  :field adcs_wheel_z_tlm_tlm_position: packet.payload.adcs_wheel_z_tlm_tlm_position
  :field adcs_wheel_z_tlm_tlm_distance_ref: packet.payload.adcs_wheel_z_tlm_tlm_distance_ref
  :field adcs_wheel_z_tlm_tlm_torque: packet.payload.adcs_wheel_z_tlm_tlm_torque
  :field adcs_wheel_z_tlm_tlm_coil_current: packet.payload.adcs_wheel_z_tlm_tlm_coil_current
  :field adcs_wheel_z_tlm_tlm_stator_temp: packet.payload.adcs_wheel_z_tlm_tlm_stator_temp
  :field adcs_wheel_z_tlm_tlm_ctrl_mode: packet.payload.adcs_wheel_z_tlm_tlm_ctrl_mode
  :field adcs_wheel_z_tlm_tlm_data_error_state: packet.payload.adcs_wheel_z_tlm_tlm_data_error_state
  :field adcs_wheel_z_tlm_tlm_pos_error_state: packet.payload.adcs_wheel_z_tlm_tlm_pos_error_state
  :field adcs_wheel_z_tlm_tlm_torque_error_state: packet.payload.adcs_wheel_z_tlm_tlm_torque_error_state
  :field adcs_wheel_z_tlm_tlm_status_invalid_telemetry: packet.payload.adcs_wheel_z_tlm_tlm_status_invalid_telemetry
  :field adcs_wheel_z_tlm_tlm_status_invalid_telecommand: packet.payload.adcs_wheel_z_tlm_tlm_status_invalid_telecommand
  :field adcs_wheel_z_tlm_tlm_status_encoder_error: packet.payload.adcs_wheel_z_tlm_tlm_status_encoder_error
  :field adcs_wheel_z_tlm_tlm_status_uart_error: packet.payload.adcs_wheel_z_tlm_tlm_status_uart_error
  :field adcs_wheel_z_tlm_tlm_status_i2c_error: packet.payload.adcs_wheel_z_tlm_tlm_status_i2c_error
  :field adcs_wheel_z_tlm_tlm_status_can_error: packet.payload.adcs_wheel_z_tlm_tlm_status_can_error
  :field adcs_wheel_z_tlm_tlm_status_config_error: packet.payload.adcs_wheel_z_tlm_tlm_status_config_error
  :field adcs_wheel_z_tlm_tlm_status_speed_error: packet.payload.adcs_wheel_z_tlm_tlm_status_speed_error
  :field antenna_uhf_state: packet.payload.antenna_uhf_state
seq:
  - id: uslp
    type: uslp_primary_header
  - id: tfdf
    type: tfdf_header
  - id: packet
    type: space_packet
types:
  uslp_primary_header:
    doc: USLP Transfer Frame Primary Header (CCSDS 732.1-B).
    seq:
      - id: version_number
        type: b4
        valid: 12
      - id: spacecraft_id
        type: b16
        valid:
          any-of:
            - 17513
            - 17514
        doc: 'Accepted: 0x4469, 0x446A.'
      - id: source_or_destination
        type: b1
      - id: vcid
        type: b6
      - id: map_id
        type: b4
      - id: end_of_frame_primary_header
        type: b1
      - id: frame_length
        type: u2
        doc: Octets in the frame minus one.
      - id: bypass_flag
        type: b1
      - id: protocol_control_command_flag
        type: b1
      - id: spare
        type: b2
      - id: ocf_flag
        type: b1
      - id: vc_frame_count_length
        type: b3
      - id: vc_frame_count
        size: vc_frame_count_length
  tfdf_header:
    doc: USLP Transfer Frame Data Field header.
    seq:
      - id: construction_rules
        type: b3
      - id: upid
        type: b5
      - id: first_header_pointer
        type: u2
        if: construction_rules < 3
  space_packet:
    doc: CCSDS Space Packet (CCSDS 133.0-B).
    seq:
      - id: version_number
        type: b3
      - id: packet_type
        type: b1
      - id: secondary_header_flag
        type: b1
      - id: apid
        type: b11
      - id: sequence_flags
        type: b2
      - id: sequence_count
        type: b14
      - id: data_length
        type: u2
        doc: Octets in the packet data field minus one.
      - id: secondary_header
        size: 6
        if: secondary_header_flag
        doc: CCSDS unsegmented time code, 4 + 2 octets.
      - id: payload
        size: 'data_length + 1 - (secondary_header_flag ? 6 : 0)'
        type:
          switch-on: apid
          cases:
            100: ping_response_packet
            101: cmd_acknowledgement_packet
            102: telemetry_basic_packet
            103: telemetry_power_packet
            104: telemetry_health_packet
            105: telemetry_config_packet
            106: telemetry_fpga_packet
            107: telemetry_radio_packet
            108: telemetry_time_packet
            109: storage_status_packet
            110: bootloader_info_packet
            111: storage_ls_packet
            112: storage_read_packet
            113: storage_fstats_packet
            114: telemetry_settings_packet
            115: ring_buffer_logs_packet
            116: disk_raw_read_resp_packet
            117: ota_resp_packet
            118: ota_sessions_info_packet
            200: eps_telemetry_packet
            201: eps_status_packet
            202: subsystems_states_packet
            203: bat_status_packet
            204: bat_tlm_packet
            205: adcs_cubesense_tlm_packet
            206: adcs_cubecomputer_tlm_packet
            207: telemetry_mission_settings_packet
            208: adcs_wheels_tlm_packet
            209: antenna_status_packet
  ping_response_packet:
    seq:
      - id: ping
        size: 32
  cmd_acknowledgement_packet:
    seq:
      - id: success
        type: b1
        doc: True if the telecommand was processed successfully, false otherwise
  telemetry_basic_packet:
    seq:
      - id: uptime_ms
        type: u8
        doc: System uptime from last boot in ms
      - id: boot_cnt
        type: u4
      - id: uhf_enabled
        type: b1
      - id: uhf_dir
        type: b1
        enum: radio_dir
      - id: uhf_state
        type: b2
        enum: radio_fsm_state
      - id: uhf_filter
        type: b1
        enum: filter_type
      - id: uhf_tx_freq
        type: b32
      - id: uhf_rx_freq
        type: b32
      - id: uhf_stats_tx_frames
        type: b32
      - id: uhf_stats_tx_frames_fail
        type: b32
      - id: uhf_stats_tx_frames_drop
        type: b32
      - id: uhf_stats_rx_frames
        type: b32
      - id: uhf_stats_rx_frames_inval
        type: b32
      - id: uhf_stats_rx_frames_drop
        type: b32
      - id: uhf_stats_last_rx_ts
        type: b64
      - id: uhf_stats_last_rssi_bits
        type: b32
      - id: uhf_stats_last_valid_rx_ts
        type: b64
      - id: uhf_stats_last_valid_rssi_bits
        type: b32
      - id: sband_enabled
        type: b1
      - id: sband_dir
        type: b1
        enum: radio_dir
      - id: sband_state
        type: b2
        enum: radio_fsm_state
      - id: sband_mixer_lock
        type: b1
      - id: sband_filter
        type: b1
        enum: filter_type
      - id: sband_tx_freq
        type: b32
      - id: sband_rx_freq
        type: b32
      - id: sband_stats_tx_frames
        type: b32
      - id: sband_stats_tx_frames_fail
        type: b32
      - id: sband_stats_tx_frames_drop
        type: b32
      - id: sband_stats_rx_frames
        type: b32
      - id: sband_stats_rx_frames_inval
        type: b32
      - id: sband_stats_rx_frames_drop
        type: b32
      - id: sband_stats_last_rx_ts
        type: b64
      - id: sband_stats_last_rssi_bits
        type: b32
      - id: sband_stats_last_valid_rx_ts
        type: b64
      - id: sband_stats_last_valid_rssi_bits
        type: b32
      - id: power_rf_5v_en
        type: b1
      - id: power_fpga_en
        type: b1
      - id: power_can1_en
        type: b1
      - id: power_can1_low_pwr
        type: b1
      - id: power_can2_en
        type: b1
      - id: power_can2_low_pwr
        type: b1
      - id: power_uhf_en
        type: b1
      - id: power_sband_en
        type: b1
      - id: power_vin_bits
        type: b32
      - id: power_iin_bits
        type: b32
      - id: power_fpga_current_bits
        type: b32
      - id: power_d_3v3_current_bits
        type: b32
      - id: power_rf_5v_current_bits
        type: b32
      - id: power_emc1702_power_bits
        type: b32
      - id: power_efuses_power_bits
        type: b32
      - id: power_vbat_bits
        type: b32
      - id: power_rf_5v_pgood
        type: b1
      - id: power_fpga_pgood
        type: b1
      - id: power_uhf_pgood
        type: b1
      - id: power_sband_pgood
        type: b1
    instances:
      uhf_stats_last_rssi:
        value: '((uhf_stats_last_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_stats_last_rssi_bits >> 23) & 255) == 0 ? 0.0
          : (((uhf_stats_last_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_stats_last_rssi_bits & 8388607) / 8388608.0) *
          (1 << (((uhf_stats_last_rssi_bits >> 23) & 255) - 127)) : (1.0 + (uhf_stats_last_rssi_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((uhf_stats_last_rssi_bits >> 23) & 255)))))'
      uhf_stats_last_valid_rssi:
        value: '((uhf_stats_last_valid_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_stats_last_valid_rssi_bits >> 23) & 255)
          == 0 ? 0.0 : (((uhf_stats_last_valid_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_stats_last_valid_rssi_bits & 8388607)
          / 8388608.0) * (1 << (((uhf_stats_last_valid_rssi_bits >> 23) & 255) - 127)) : (1.0 + (uhf_stats_last_valid_rssi_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_stats_last_valid_rssi_bits >> 23) & 255)))))'
      sband_stats_last_rssi:
        value: '((sband_stats_last_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_stats_last_rssi_bits >> 23) & 255) == 0
          ? 0.0 : (((sband_stats_last_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (sband_stats_last_rssi_bits & 8388607) / 8388608.0)
          * (1 << (((sband_stats_last_rssi_bits >> 23) & 255) - 127)) : (1.0 + (sband_stats_last_rssi_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((sband_stats_last_rssi_bits >> 23) & 255)))))'
      sband_stats_last_valid_rssi:
        value: '((sband_stats_last_valid_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_stats_last_valid_rssi_bits >> 23)
          & 255) == 0 ? 0.0 : (((sband_stats_last_valid_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (sband_stats_last_valid_rssi_bits
          & 8388607) / 8388608.0) * (1 << (((sband_stats_last_valid_rssi_bits >> 23) & 255) - 127)) : (1.0 + (sband_stats_last_valid_rssi_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((sband_stats_last_valid_rssi_bits >> 23) & 255)))))'
      power_vin:
        value: '((power_vin_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_vin_bits >> 23) & 255) == 0 ? 0.0 : (((power_vin_bits
          >> 23) & 255) >= 127 ? (1.0 + (power_vin_bits & 8388607) / 8388608.0) * (1 << (((power_vin_bits >> 23) & 255) -
          127)) : (1.0 + (power_vin_bits & 8388607) / 8388608.0) / (1 << (127 - ((power_vin_bits >> 23) & 255)))))'
      power_iin:
        value: '((power_iin_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_iin_bits >> 23) & 255) == 0 ? 0.0 : (((power_iin_bits
          >> 23) & 255) >= 127 ? (1.0 + (power_iin_bits & 8388607) / 8388608.0) * (1 << (((power_iin_bits >> 23) & 255) -
          127)) : (1.0 + (power_iin_bits & 8388607) / 8388608.0) / (1 << (127 - ((power_iin_bits >> 23) & 255)))))'
      power_fpga_current:
        value: '((power_fpga_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_fpga_current_bits >> 23) & 255) == 0 ? 0.0
          : (((power_fpga_current_bits >> 23) & 255) >= 127 ? (1.0 + (power_fpga_current_bits & 8388607) / 8388608.0) * (1
          << (((power_fpga_current_bits >> 23) & 255) - 127)) : (1.0 + (power_fpga_current_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((power_fpga_current_bits >> 23) & 255)))))'
      power_d_3v3_current:
        value: '((power_d_3v3_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_d_3v3_current_bits >> 23) & 255) == 0 ? 0.0
          : (((power_d_3v3_current_bits >> 23) & 255) >= 127 ? (1.0 + (power_d_3v3_current_bits & 8388607) / 8388608.0) *
          (1 << (((power_d_3v3_current_bits >> 23) & 255) - 127)) : (1.0 + (power_d_3v3_current_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((power_d_3v3_current_bits >> 23) & 255)))))'
      power_rf_5v_current:
        value: '((power_rf_5v_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_rf_5v_current_bits >> 23) & 255) == 0 ? 0.0
          : (((power_rf_5v_current_bits >> 23) & 255) >= 127 ? (1.0 + (power_rf_5v_current_bits & 8388607) / 8388608.0) *
          (1 << (((power_rf_5v_current_bits >> 23) & 255) - 127)) : (1.0 + (power_rf_5v_current_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((power_rf_5v_current_bits >> 23) & 255)))))'
      power_emc1702_power:
        value: '((power_emc1702_power_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_emc1702_power_bits >> 23) & 255) == 0 ? 0.0
          : (((power_emc1702_power_bits >> 23) & 255) >= 127 ? (1.0 + (power_emc1702_power_bits & 8388607) / 8388608.0) *
          (1 << (((power_emc1702_power_bits >> 23) & 255) - 127)) : (1.0 + (power_emc1702_power_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((power_emc1702_power_bits >> 23) & 255)))))'
      power_efuses_power:
        value: '((power_efuses_power_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_efuses_power_bits >> 23) & 255) == 0 ? 0.0
          : (((power_efuses_power_bits >> 23) & 255) >= 127 ? (1.0 + (power_efuses_power_bits & 8388607) / 8388608.0) * (1
          << (((power_efuses_power_bits >> 23) & 255) - 127)) : (1.0 + (power_efuses_power_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((power_efuses_power_bits >> 23) & 255)))))'
      power_vbat:
        value: '((power_vbat_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_vbat_bits >> 23) & 255) == 0 ? 0.0 : (((power_vbat_bits
          >> 23) & 255) >= 127 ? (1.0 + (power_vbat_bits & 8388607) / 8388608.0) * (1 << (((power_vbat_bits >> 23) & 255)
          - 127)) : (1.0 + (power_vbat_bits & 8388607) / 8388608.0) / (1 << (127 - ((power_vbat_bits >> 23) & 255)))))'
  telemetry_power_packet:
    seq:
      - id: power_rf_5v_en
        type: b1
      - id: power_fpga_en
        type: b1
      - id: power_can1_en
        type: b1
      - id: power_can1_low_pwr
        type: b1
      - id: power_can2_en
        type: b1
      - id: power_can2_low_pwr
        type: b1
      - id: power_uhf_en
        type: b1
      - id: power_sband_en
        type: b1
      - id: power_vin
        type: f4
      - id: power_iin
        type: f4
      - id: power_fpga_current
        type: f4
      - id: power_d_3v3_current
        type: f4
      - id: power_rf_5v_current
        type: f4
      - id: power_emc1702_power
        type: f4
      - id: power_efuses_power
        type: f4
      - id: power_vbat
        type: f4
      - id: power_rf_5v_pgood
        type: b1
      - id: power_fpga_pgood
        type: b1
      - id: power_uhf_pgood
        type: b1
      - id: power_sband_pgood
        type: b1
  telemetry_health_packet:
    seq:
      - id: uptime_ms
        type: u8
        doc: System uptime from last boot in ms
      - id: boot_cnt
        type: u4
      - id: sens_temp_pcb
        type: f4
      - id: sens_temp_uhf_pa
        type: f4
      - id: sens_temp_sband_pa
        type: f4
      - id: sens_temp_uhf_alert
        type: b1
      - id: sens_temp_sband_alert
        type: b1
      - id: rst_reason_reset_temperature
        type: b1
        doc: Temperature reset
      - id: rst_reason_reset_user
        type: b1
        doc: User reset
      - id: rst_reason_reset_hardware
        type: b1
        doc: Hardware reset
      - id: rst_reason_reset_clock
        type: b1
        doc: Reset caused by a clock error
      - id: rst_reason_reset_pll
        type: b1
        doc: Reset caused by a PLL error
      - id: rst_reason_reset_parity
        type: b1
        doc: Reset caused by a parity error
      - id: rst_reason_reset_cpu_lockup
        type: b1
        doc: Reset caused by CPU lock-up detection
      - id: rst_reason_reset_low_power_wake
        type: b1
        doc: Waking up from low power mode
      - id: rst_reason_reset_security
        type: b1
        doc: Reset caused by a security violation
      - id: rst_reason_reset_debug
        type: b1
        doc: Reset caused by a debug event
      - id: rst_reason_reset_watchdog
        type: b1
        doc: Reset caused by watchdog timer expiration
      - id: rst_reason_reset_por
        type: b1
        doc: Power-on reset (POR)
      - id: rst_reason_reset_brownout
        type: b1
        doc: Brownout reset (drop in voltage) below 2.8V
      - id: rst_reason_reset_software
        type: b1
        doc: Software reset
      - id: rst_reason_reset_pin
        type: b1
        doc: Reset caused by external pin
      - id: power_rf_5v_en
        type: b1
      - id: power_fpga_en
        type: b1
      - id: power_can1_en
        type: b1
      - id: power_can1_low_pwr
        type: b1
      - id: power_can2_en
        type: b1
      - id: power_can2_low_pwr
        type: b1
      - id: power_uhf_en
        type: b1
      - id: power_sband_en
        type: b1
      - id: power_vin_bits
        type: b32
      - id: power_iin_bits
        type: b32
      - id: power_fpga_current_bits
        type: b32
      - id: power_d_3v3_current_bits
        type: b32
      - id: power_rf_5v_current_bits
        type: b32
      - id: power_emc1702_power_bits
        type: b32
      - id: power_efuses_power_bits
        type: b32
      - id: power_vbat_bits
        type: b32
      - id: power_rf_5v_pgood
        type: b1
      - id: power_fpga_pgood
        type: b1
      - id: power_uhf_pgood
        type: b1
      - id: power_sband_pgood
        type: b1
      - id: thermal_monitor_sensors_state_uhf_triggered
        type: b1
      - id: thermal_monitor_sensors_state_sband_triggered
        type: b1
      - id: thermal_monitor_sensors_state_uhf_sensor_valid
        type: b1
      - id: thermal_monitor_sensors_state_sband_sensor_valid
        type: b1
      - id: thermal_monitor_sensors_state_pcb_sensor_valid
        type: b1
      - id: skip_before_exception
        type: b6
      - id: exception
        type: strz
        encoding: UTF-8
        doc: The message of the latest exception thrown
    instances:
      power_vin:
        value: '((power_vin_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_vin_bits >> 23) & 255) == 0 ? 0.0 : (((power_vin_bits
          >> 23) & 255) >= 127 ? (1.0 + (power_vin_bits & 8388607) / 8388608.0) * (1 << (((power_vin_bits >> 23) & 255) -
          127)) : (1.0 + (power_vin_bits & 8388607) / 8388608.0) / (1 << (127 - ((power_vin_bits >> 23) & 255)))))'
      power_iin:
        value: '((power_iin_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_iin_bits >> 23) & 255) == 0 ? 0.0 : (((power_iin_bits
          >> 23) & 255) >= 127 ? (1.0 + (power_iin_bits & 8388607) / 8388608.0) * (1 << (((power_iin_bits >> 23) & 255) -
          127)) : (1.0 + (power_iin_bits & 8388607) / 8388608.0) / (1 << (127 - ((power_iin_bits >> 23) & 255)))))'
      power_fpga_current:
        value: '((power_fpga_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_fpga_current_bits >> 23) & 255) == 0 ? 0.0
          : (((power_fpga_current_bits >> 23) & 255) >= 127 ? (1.0 + (power_fpga_current_bits & 8388607) / 8388608.0) * (1
          << (((power_fpga_current_bits >> 23) & 255) - 127)) : (1.0 + (power_fpga_current_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((power_fpga_current_bits >> 23) & 255)))))'
      power_d_3v3_current:
        value: '((power_d_3v3_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_d_3v3_current_bits >> 23) & 255) == 0 ? 0.0
          : (((power_d_3v3_current_bits >> 23) & 255) >= 127 ? (1.0 + (power_d_3v3_current_bits & 8388607) / 8388608.0) *
          (1 << (((power_d_3v3_current_bits >> 23) & 255) - 127)) : (1.0 + (power_d_3v3_current_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((power_d_3v3_current_bits >> 23) & 255)))))'
      power_rf_5v_current:
        value: '((power_rf_5v_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_rf_5v_current_bits >> 23) & 255) == 0 ? 0.0
          : (((power_rf_5v_current_bits >> 23) & 255) >= 127 ? (1.0 + (power_rf_5v_current_bits & 8388607) / 8388608.0) *
          (1 << (((power_rf_5v_current_bits >> 23) & 255) - 127)) : (1.0 + (power_rf_5v_current_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((power_rf_5v_current_bits >> 23) & 255)))))'
      power_emc1702_power:
        value: '((power_emc1702_power_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_emc1702_power_bits >> 23) & 255) == 0 ? 0.0
          : (((power_emc1702_power_bits >> 23) & 255) >= 127 ? (1.0 + (power_emc1702_power_bits & 8388607) / 8388608.0) *
          (1 << (((power_emc1702_power_bits >> 23) & 255) - 127)) : (1.0 + (power_emc1702_power_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((power_emc1702_power_bits >> 23) & 255)))))'
      power_efuses_power:
        value: '((power_efuses_power_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_efuses_power_bits >> 23) & 255) == 0 ? 0.0
          : (((power_efuses_power_bits >> 23) & 255) >= 127 ? (1.0 + (power_efuses_power_bits & 8388607) / 8388608.0) * (1
          << (((power_efuses_power_bits >> 23) & 255) - 127)) : (1.0 + (power_efuses_power_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((power_efuses_power_bits >> 23) & 255)))))'
      power_vbat:
        value: '((power_vbat_bits >> 31) == 1 ? -1.0 : 1.0) * (((power_vbat_bits >> 23) & 255) == 0 ? 0.0 : (((power_vbat_bits
          >> 23) & 255) >= 127 ? (1.0 + (power_vbat_bits & 8388607) / 8388608.0) * (1 << (((power_vbat_bits >> 23) & 255)
          - 127)) : (1.0 + (power_vbat_bits & 8388607) / 8388608.0) / (1 << (127 - ((power_vbat_bits >> 23) & 255)))))'
  telemetry_config_packet:
    seq:
      - id: ver_hw_major
        type: u4
      - id: ver_hw_minor
        type: u4
      - id: ver_hw_patch
        type: u4
      - id: ver_lib_major
        type: u4
      - id: ver_lib_minor
        type: u4
      - id: ver_lib_patch
        type: u4
      - id: ver_lib_git_hash
        type: strz
        encoding: UTF-8
        size: 32
      - id: ver_fw_major
        type: u4
      - id: ver_fw_minor
        type: u4
      - id: ver_fw_patch
        type: u4
      - id: ver_fw_git_hash
        type: strz
        encoding: UTF-8
        size: 32
      - id: uhf_tx_inhibit
        type: b1
      - id: sband_tx_inhibit
        type: b1
  telemetry_fpga_packet:
    seq:
      - id: fpga_enabled
        type: b1
        doc: True if the FPGA is enabled
      - id: fpga_done
        type: b1
        doc: The state of the FPGA_DONE GPIO
      - id: fpga_emmc
        type: b1
        doc: True if the FPGA has access to the EMMC, false otherwise
      - id: fpga_rx_irq
        type: b1
        doc: Returns the state of the RX_INT GPIO
      - id: fpga_ip_rst
        type: b1
        doc: Returns the state of the IP_RESET GPIO
      - id: fpga_boot_mode
        type: b2
        enum: fpga_boot_mode
        doc: Selected boot mode that the FPGA is set to
  telemetry_radio_packet:
    seq:
      - id: uhf_enabled
        type: b1
      - id: uhf_dir
        type: b1
        enum: radio_dir
      - id: uhf_state
        type: b2
        enum: radio_fsm_state
      - id: uhf_filter
        type: b1
        enum: filter_type
      - id: uhf_tx_freq
        type: b32
      - id: uhf_rx_freq
        type: b32
      - id: uhf_stats_tx_frames
        type: b32
      - id: uhf_stats_tx_frames_fail
        type: b32
      - id: uhf_stats_tx_frames_drop
        type: b32
      - id: uhf_stats_rx_frames
        type: b32
      - id: uhf_stats_rx_frames_inval
        type: b32
      - id: uhf_stats_rx_frames_drop
        type: b32
      - id: uhf_stats_last_rx_ts
        type: b64
      - id: uhf_stats_last_rssi_bits
        type: b32
      - id: uhf_stats_last_valid_rx_ts
        type: b64
      - id: uhf_stats_last_valid_rssi_bits
        type: b32
      - id: sband_enabled
        type: b1
      - id: sband_dir
        type: b1
        enum: radio_dir
      - id: sband_state
        type: b2
        enum: radio_fsm_state
      - id: sband_mixer_lock
        type: b1
      - id: sband_filter
        type: b1
        enum: filter_type
      - id: sband_tx_freq
        type: b32
      - id: sband_rx_freq
        type: b32
      - id: sband_stats_tx_frames
        type: b32
      - id: sband_stats_tx_frames_fail
        type: b32
      - id: sband_stats_tx_frames_drop
        type: b32
      - id: sband_stats_rx_frames
        type: b32
      - id: sband_stats_rx_frames_inval
        type: b32
      - id: sband_stats_rx_frames_drop
        type: b32
      - id: sband_stats_last_rx_ts
        type: b64
      - id: sband_stats_last_rssi_bits
        type: b32
      - id: sband_stats_last_valid_rx_ts
        type: b64
      - id: sband_stats_last_valid_rssi_bits
        type: b32
      - id: pll_clk_src
        type: b1
        enum: pll_clk_src
        doc: Clock source for the AT86RF215 PLL
    instances:
      uhf_stats_last_rssi:
        value: '((uhf_stats_last_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_stats_last_rssi_bits >> 23) & 255) == 0 ? 0.0
          : (((uhf_stats_last_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_stats_last_rssi_bits & 8388607) / 8388608.0) *
          (1 << (((uhf_stats_last_rssi_bits >> 23) & 255) - 127)) : (1.0 + (uhf_stats_last_rssi_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((uhf_stats_last_rssi_bits >> 23) & 255)))))'
      uhf_stats_last_valid_rssi:
        value: '((uhf_stats_last_valid_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_stats_last_valid_rssi_bits >> 23) & 255)
          == 0 ? 0.0 : (((uhf_stats_last_valid_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_stats_last_valid_rssi_bits & 8388607)
          / 8388608.0) * (1 << (((uhf_stats_last_valid_rssi_bits >> 23) & 255) - 127)) : (1.0 + (uhf_stats_last_valid_rssi_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_stats_last_valid_rssi_bits >> 23) & 255)))))'
      sband_stats_last_rssi:
        value: '((sband_stats_last_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_stats_last_rssi_bits >> 23) & 255) == 0
          ? 0.0 : (((sband_stats_last_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (sband_stats_last_rssi_bits & 8388607) / 8388608.0)
          * (1 << (((sband_stats_last_rssi_bits >> 23) & 255) - 127)) : (1.0 + (sband_stats_last_rssi_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((sband_stats_last_rssi_bits >> 23) & 255)))))'
      sband_stats_last_valid_rssi:
        value: '((sband_stats_last_valid_rssi_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_stats_last_valid_rssi_bits >> 23)
          & 255) == 0 ? 0.0 : (((sband_stats_last_valid_rssi_bits >> 23) & 255) >= 127 ? (1.0 + (sband_stats_last_valid_rssi_bits
          & 8388607) / 8388608.0) * (1 << (((sband_stats_last_valid_rssi_bits >> 23) & 255) - 127)) : (1.0 + (sband_stats_last_valid_rssi_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((sband_stats_last_valid_rssi_bits >> 23) & 255)))))'
  telemetry_time_packet:
    seq:
      - id: uptime_ms
        type: u8
        doc: System uptime from last boot in ms
      - id: current_time_epoch_ms_time_src
        type: u1
        enum: time_src_t
      - id: current_time_epoch_ms_time_ms
        type: u8
      - id: gnss_info_satellites_cnt
        type: u4
      - id: gnss_info_hdop
        type: u4
      - id: gnss_info_fix_status
        type: u1
        enum: gnss_fix_status
      - id: gnss_info_fix_quality
        type: u1
        enum: gnss_fix_quality
      - id: gnss_utc_hour
        type: u4
      - id: gnss_utc_minute
        type: u4
      - id: gnss_utc_millisecond
        type: u4
      - id: gnss_utc_month_day
        type: u4
      - id: gnss_utc_month
        type: u4
      - id: gnss_utc_century_year
        type: u4
      - id: gnss_nav_latitude
        type: f4
      - id: gnss_nav_longtitude
        type: f4
      - id: gnss_nav_bearing
        type: f4
      - id: gnss_nav_speed
        type: f4
      - id: gnss_nav_altitude
        type: f4
      - id: gnss_last_gnss_update_uptime
        type: u8
        doc: The uptime timestamp of the last received NMEA message with GPS Fix
      - id: gnss_last_nmea_update_uptime
        type: u8
        doc: The uptime timestamp of the last received NMEA message (with or without GPS Fix). Can be used to debug GNSS issues
  storage_status_packet:
    seq:
      - id: storage_enabled
        type: b1
      - id: storage_mounted
        type: b1
      - id: storage_direction
        type: b1
        enum: storage_direction
  bootloader_info_packet:
    seq:
      - id: blinfo_mode
        type: u1
        enum: blinfo_mode
        doc: Bootloader mode
      - id: blinfo_signature_type
        type: u1
        enum: blinfo_signature_type
        doc: Bootloader signature type
      - id: blinfo_recovery
        type: u1
        enum: blinfo_recovery
        doc: Bootloader recovery type
      - id: blinfo_running_slot
        type: u1
        doc: Current running slot
      - id: blinfo_bootloader_version_major
        type: u4
      - id: blinfo_bootloader_version_minor
        type: u4
      - id: blinfo_bootloader_version_patch
        type: u4
      - id: blinfo_max_application_size
        type: u4
        doc: Maximum application size in MB
      - id: is_img_confirmed
        type: b1
        doc: True if the currently running image is confirmed, false otherwise
      - id: slot0_info_size
        type: b32
      - id: slot0_info_version_major
        type: b32
      - id: slot0_info_version_minor
        type: b32
      - id: slot0_info_version_patch
        type: b32
      - id: slot1_info_size
        type: b32
      - id: slot1_info_version_major
        type: b32
      - id: slot1_info_version_minor
        type: b32
      - id: slot1_info_version_patch
        type: b32
  storage_ls_packet:
    seq:
      - id: storage_ls_result
        type: strz
        encoding: UTF-8
  storage_read_packet:
    seq:
      - id: storage_read_size
        type: u4
      - id: storage_read_result
        size: storage_read_size
  storage_fstats_packet:
    seq:
      - id: storage_fstats_result_filename
        type: strz
        encoding: UTF-8
      - id: storage_fstats_result_size
        type: u4
      - id: storage_fstats_result_type
        type: b1
        enum: storage_file_type
  telemetry_settings_packet:
    seq:
      - id: boot_cnt
        type: u4
      - id: io_wdt_period_min
        type: u4
      - id: pll_clk_src
        type: b1
        enum: pll_clk_src
        doc: Clock source for the AT86RF215 PLL
      - id: uhf_radio_params_tx_freq
        type: b32
      - id: uhf_radio_params_rx_freq
        type: b32
      - id: uhf_radio_params_tx_en
        type: b1
      - id: uhf_radio_params_tx_gain_bits
        type: b32
      - id: uhf_radio_params_rffe_params_rx_range_min
        type: b32
      - id: uhf_radio_params_rffe_params_rx_range_max
        type: b32
      - id: uhf_radio_params_rffe_params_tx_range_min
        type: b32
      - id: uhf_radio_params_rffe_params_tx_range_max
        type: b32
      - id: uhf_radio_params_rffe_params_agc0_range_min_bits
        type: b32
      - id: uhf_radio_params_rffe_params_agc0_range_max_bits
        type: b32
      - id: uhf_radio_params_rffe_params_gain0_range_min_bits
        type: b32
      - id: uhf_radio_params_rffe_params_gain0_range_max_bits
        type: b32
      - id: uhf_radio_params_rffe_params_agc0_calib_slope_bits
        type: b32
      - id: uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits
        type: b32
      - id: uhf_radio_params_rffe_params_gain0_calib_slope_bits
        type: b32
      - id: uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits
        type: b32
      - id: uhf_radio_params_filter
        type: b1
        enum: filter_type
      - id: uhf_radio_params_gain_mode_gain0_mode
        type: b1
        enum: agc_mode
      - id: uhf_radio_params_gain_mode_gain1_mode
        type: b1
        enum: agc_mode
      - id: uhf_radio_params_gain_agc0_target_bits
        type: b32
        doc: AGC target level of the RFFE
      - id: uhf_radio_params_gain_gain0_bits
        type: b32
        doc: Fixed gain of the RFFE
      - id: uhf_radio_params_gain_agc1_avg
        type: b2
        enum: at86rf215_agc_avgs_t
      - id: uhf_radio_params_gain_agc1_input
        type: b1
        enum: at86rf215_agc_source
      - id: uhf_radio_params_gain_agc1_target
        type: b3
        enum: at86rf215_agc_tgt_t
      - id: uhf_radio_params_gain_gain1_bits
        type: b32
        doc: Fixed gain of the AT86RF215
      - id: uhf_radio_params_tx_modulation
        type: b3
        enum: modulation
      - id: uhf_radio_params_rx_modulation
        type: b3
        enum: modulation
      - id: uhf_radio_params_tx_fsk_conf_rate
        type: b3
        enum: at86rf215_fsk_srate_t
      - id: uhf_radio_params_tx_fsk_conf_mod_index_bits
        type: b32
        doc: Modulation Index
      - id: uhf_radio_params_tx_fsk_conf_shaping_bits
        type: b32
        doc: FSK 3-dB bandwidth of the shaping filter (0.5 - 2.0)
      - id: uhf_radio_params_rx_fsk_conf_rate
        type: b3
        enum: at86rf215_fsk_srate_t
      - id: uhf_radio_params_rx_fsk_conf_mod_index_bits
        type: b32
        doc: Modulation Index
      - id: uhf_radio_params_radio_en
        type: b1
      - id: uhf_radio_params_trx_turnaround_time_ms
        type: u4
      - id: uhf_radio_params_rx_on_secs
        type: u4
        doc: RX ON time in seconds
      - id: uhf_radio_params_rx_off_secs
        type: u4
        doc: RX OFF time in seconds
      - id: sband_radio_params_tx_freq
        type: u4
      - id: sband_radio_params_rx_freq
        type: u4
      - id: sband_radio_params_tx_en
        type: b1
      - id: sband_radio_params_tx_gain_bits
        type: b32
      - id: sband_radio_params_rffe_params_rx_range_min
        type: b32
      - id: sband_radio_params_rffe_params_rx_range_max
        type: b32
      - id: sband_radio_params_rffe_params_tx_range_min
        type: b32
      - id: sband_radio_params_rffe_params_tx_range_max
        type: b32
      - id: sband_radio_params_rffe_params_agc0_range_min_bits
        type: b32
      - id: sband_radio_params_rffe_params_agc0_range_max_bits
        type: b32
      - id: sband_radio_params_rffe_params_gain0_range_min_bits
        type: b32
      - id: sband_radio_params_rffe_params_gain0_range_max_bits
        type: b32
      - id: sband_radio_params_rffe_params_agc0_calib_slope_bits
        type: b32
      - id: sband_radio_params_rffe_params_agc0_calib_intrcpt_bits
        type: b32
      - id: sband_radio_params_rffe_params_gain0_calib_slope_bits
        type: b32
      - id: sband_radio_params_rffe_params_gain0_calib_intrcpt_bits
        type: b32
      - id: sband_radio_params_filter
        type: b1
        enum: filter_type
      - id: sband_radio_params_gain_mode_gain0_mode
        type: b1
        enum: agc_mode
      - id: sband_radio_params_gain_mode_gain1_mode
        type: b1
        enum: agc_mode
      - id: sband_radio_params_gain_agc0_target_bits
        type: b32
        doc: AGC target level of the RFFE
      - id: sband_radio_params_gain_gain0_bits
        type: b32
        doc: Fixed gain of the RFFE
      - id: sband_radio_params_gain_agc1_avg
        type: b2
        enum: at86rf215_agc_avgs_t
      - id: sband_radio_params_gain_agc1_input
        type: b1
        enum: at86rf215_agc_source
      - id: sband_radio_params_gain_agc1_target
        type: b3
        enum: at86rf215_agc_tgt_t
      - id: sband_radio_params_gain_gain1_bits
        type: b32
        doc: Fixed gain of the AT86RF215
      - id: sband_radio_params_tx_modulation
        type: b3
        enum: modulation
      - id: sband_radio_params_rx_modulation
        type: b3
        enum: modulation
      - id: sband_radio_params_tx_fsk_conf_rate
        type: b3
        enum: at86rf215_fsk_srate_t
      - id: sband_radio_params_tx_fsk_conf_mod_index_bits
        type: b32
        doc: Modulation Index
      - id: sband_radio_params_tx_fsk_conf_shaping_bits
        type: b32
        doc: FSK 3-dB bandwidth of the shaping filter (0.5 - 2.0)
      - id: sband_radio_params_rx_fsk_conf_rate
        type: b3
        enum: at86rf215_fsk_srate_t
      - id: sband_radio_params_rx_fsk_conf_mod_index_bits
        type: b32
        doc: Modulation Index
      - id: sband_radio_params_radio_en
        type: b1
      - id: sband_radio_params_trx_turnaround_time_ms
        type: b32
      - id: sband_radio_params_rx_on_secs
        type: b32
        doc: RX ON time in seconds
      - id: sband_radio_params_rx_off_secs
        type: b32
        doc: RX OFF time in seconds
      - id: thermal_monitor_params_uhf_shutdown_temperature_bits
        type: b32
      - id: thermal_monitor_params_uhf_enable_temperature_bits
        type: b32
      - id: thermal_monitor_params_sband_shutdown_temperature_bits
        type: b32
      - id: thermal_monitor_params_sband_enable_temperature_bits
        type: b32
      - id: thermal_monitor_params_pcb_shutdown_temperature_bits
        type: b32
      - id: thermal_monitor_params_pcb_enable_temperature_bits
        type: b32
      - id: thermal_monitor_params_min_valid_temperature_bits
        type: b32
      - id: thermal_monitor_params_max_valid_temperature_bits
        type: b32
    instances:
      uhf_radio_params_tx_gain:
        value: '((uhf_radio_params_tx_gain_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_tx_gain_bits >> 23) & 255)
          == 0 ? 0.0 : (((uhf_radio_params_tx_gain_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_tx_gain_bits & 8388607)
          / 8388608.0) * (1 << (((uhf_radio_params_tx_gain_bits >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_tx_gain_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_tx_gain_bits >> 23) & 255)))))'
      uhf_radio_params_rffe_params_agc0_range_min:
        value: '((uhf_radio_params_rffe_params_agc0_range_min_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_agc0_range_min_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_agc0_range_min_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_rffe_params_agc0_range_min_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_agc0_range_min_bits >> 23) & 255) - 127)) : (1.0
          + (uhf_radio_params_rffe_params_agc0_range_min_bits & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_rffe_params_agc0_range_min_bits
          >> 23) & 255)))))'
      uhf_radio_params_rffe_params_agc0_range_max:
        value: '((uhf_radio_params_rffe_params_agc0_range_max_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_agc0_range_max_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_agc0_range_max_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_rffe_params_agc0_range_max_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_agc0_range_max_bits >> 23) & 255) - 127)) : (1.0
          + (uhf_radio_params_rffe_params_agc0_range_max_bits & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_rffe_params_agc0_range_max_bits
          >> 23) & 255)))))'
      uhf_radio_params_rffe_params_gain0_range_min:
        value: '((uhf_radio_params_rffe_params_gain0_range_min_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_gain0_range_min_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_gain0_range_min_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_rffe_params_gain0_range_min_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_gain0_range_min_bits >> 23) & 255) - 127)) : (1.0
          + (uhf_radio_params_rffe_params_gain0_range_min_bits & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_rffe_params_gain0_range_min_bits
          >> 23) & 255)))))'
      uhf_radio_params_rffe_params_gain0_range_max:
        value: '((uhf_radio_params_rffe_params_gain0_range_max_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_gain0_range_max_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_gain0_range_max_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_rffe_params_gain0_range_max_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_gain0_range_max_bits >> 23) & 255) - 127)) : (1.0
          + (uhf_radio_params_rffe_params_gain0_range_max_bits & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_rffe_params_gain0_range_max_bits
          >> 23) & 255)))))'
      uhf_radio_params_rffe_params_agc0_calib_slope:
        value: '((uhf_radio_params_rffe_params_agc0_calib_slope_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_agc0_calib_slope_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_agc0_calib_slope_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_rffe_params_agc0_calib_slope_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_agc0_calib_slope_bits >> 23) & 255) - 127)) : (1.0
          + (uhf_radio_params_rffe_params_agc0_calib_slope_bits & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_rffe_params_agc0_calib_slope_bits
          >> 23) & 255)))))'
      uhf_radio_params_rffe_params_agc0_calib_intrcpt:
        value: '((uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits >> 23) & 255) >= 127 ? (1.0 +
          (uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits
          >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits & 8388607) / 8388608.0) / (1
          << (127 - ((uhf_radio_params_rffe_params_agc0_calib_intrcpt_bits >> 23) & 255)))))'
      uhf_radio_params_rffe_params_gain0_calib_slope:
        value: '((uhf_radio_params_rffe_params_gain0_calib_slope_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_gain0_calib_slope_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_gain0_calib_slope_bits >> 23) & 255) >= 127 ? (1.0 +
          (uhf_radio_params_rffe_params_gain0_calib_slope_bits & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_gain0_calib_slope_bits
          >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_rffe_params_gain0_calib_slope_bits & 8388607) / 8388608.0) / (1
          << (127 - ((uhf_radio_params_rffe_params_gain0_calib_slope_bits >> 23) & 255)))))'
      uhf_radio_params_rffe_params_gain0_calib_intrcpt:
        value: '((uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits >> 23) & 255) >= 127 ? (1.0
          + (uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits
          >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((uhf_radio_params_rffe_params_gain0_calib_intrcpt_bits >> 23) & 255)))))'
      uhf_radio_params_gain_agc0_target:
        value: '((uhf_radio_params_gain_agc0_target_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_gain_agc0_target_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_gain_agc0_target_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_gain_agc0_target_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_gain_agc0_target_bits >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_gain_agc0_target_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_gain_agc0_target_bits >> 23) & 255)))))'
      uhf_radio_params_gain_gain0:
        value: '((uhf_radio_params_gain_gain0_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_gain_gain0_bits >> 23)
          & 255) == 0 ? 0.0 : (((uhf_radio_params_gain_gain0_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_gain_gain0_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_gain_gain0_bits >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_gain_gain0_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_gain_gain0_bits >> 23) & 255)))))'
      uhf_radio_params_gain_gain1:
        value: '((uhf_radio_params_gain_gain1_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_gain_gain1_bits >> 23)
          & 255) == 0 ? 0.0 : (((uhf_radio_params_gain_gain1_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_gain_gain1_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_gain_gain1_bits >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_gain_gain1_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_gain_gain1_bits >> 23) & 255)))))'
      uhf_radio_params_tx_fsk_conf_mod_index:
        value: '((uhf_radio_params_tx_fsk_conf_mod_index_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_tx_fsk_conf_mod_index_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_tx_fsk_conf_mod_index_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_tx_fsk_conf_mod_index_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_tx_fsk_conf_mod_index_bits >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_tx_fsk_conf_mod_index_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_tx_fsk_conf_mod_index_bits >> 23) & 255)))))'
      uhf_radio_params_tx_fsk_conf_shaping:
        value: '((uhf_radio_params_tx_fsk_conf_shaping_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_tx_fsk_conf_shaping_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_tx_fsk_conf_shaping_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_tx_fsk_conf_shaping_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_tx_fsk_conf_shaping_bits >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_tx_fsk_conf_shaping_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_tx_fsk_conf_shaping_bits >> 23) & 255)))))'
      uhf_radio_params_rx_fsk_conf_mod_index:
        value: '((uhf_radio_params_rx_fsk_conf_mod_index_bits >> 31) == 1 ? -1.0 : 1.0) * (((uhf_radio_params_rx_fsk_conf_mod_index_bits
          >> 23) & 255) == 0 ? 0.0 : (((uhf_radio_params_rx_fsk_conf_mod_index_bits >> 23) & 255) >= 127 ? (1.0 + (uhf_radio_params_rx_fsk_conf_mod_index_bits
          & 8388607) / 8388608.0) * (1 << (((uhf_radio_params_rx_fsk_conf_mod_index_bits >> 23) & 255) - 127)) : (1.0 + (uhf_radio_params_rx_fsk_conf_mod_index_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((uhf_radio_params_rx_fsk_conf_mod_index_bits >> 23) & 255)))))'
      sband_radio_params_tx_gain:
        value: '((sband_radio_params_tx_gain_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_tx_gain_bits >> 23) &
          255) == 0 ? 0.0 : (((sband_radio_params_tx_gain_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_tx_gain_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_tx_gain_bits >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_tx_gain_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_tx_gain_bits >> 23) & 255)))))'
      sband_radio_params_rffe_params_agc0_range_min:
        value: '((sband_radio_params_rffe_params_agc0_range_min_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_agc0_range_min_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_agc0_range_min_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_rffe_params_agc0_range_min_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_agc0_range_min_bits >> 23) & 255) - 127)) : (1.0
          + (sband_radio_params_rffe_params_agc0_range_min_bits & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_rffe_params_agc0_range_min_bits
          >> 23) & 255)))))'
      sband_radio_params_rffe_params_agc0_range_max:
        value: '((sband_radio_params_rffe_params_agc0_range_max_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_agc0_range_max_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_agc0_range_max_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_rffe_params_agc0_range_max_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_agc0_range_max_bits >> 23) & 255) - 127)) : (1.0
          + (sband_radio_params_rffe_params_agc0_range_max_bits & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_rffe_params_agc0_range_max_bits
          >> 23) & 255)))))'
      sband_radio_params_rffe_params_gain0_range_min:
        value: '((sband_radio_params_rffe_params_gain0_range_min_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_gain0_range_min_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_gain0_range_min_bits >> 23) & 255) >= 127 ? (1.0 +
          (sband_radio_params_rffe_params_gain0_range_min_bits & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_gain0_range_min_bits
          >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_rffe_params_gain0_range_min_bits & 8388607) / 8388608.0) / (1
          << (127 - ((sband_radio_params_rffe_params_gain0_range_min_bits >> 23) & 255)))))'
      sband_radio_params_rffe_params_gain0_range_max:
        value: '((sband_radio_params_rffe_params_gain0_range_max_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_gain0_range_max_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_gain0_range_max_bits >> 23) & 255) >= 127 ? (1.0 +
          (sband_radio_params_rffe_params_gain0_range_max_bits & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_gain0_range_max_bits
          >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_rffe_params_gain0_range_max_bits & 8388607) / 8388608.0) / (1
          << (127 - ((sband_radio_params_rffe_params_gain0_range_max_bits >> 23) & 255)))))'
      sband_radio_params_rffe_params_agc0_calib_slope:
        value: '((sband_radio_params_rffe_params_agc0_calib_slope_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_agc0_calib_slope_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_agc0_calib_slope_bits >> 23) & 255) >= 127 ? (1.0 +
          (sband_radio_params_rffe_params_agc0_calib_slope_bits & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_agc0_calib_slope_bits
          >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_rffe_params_agc0_calib_slope_bits & 8388607) / 8388608.0) / (1
          << (127 - ((sband_radio_params_rffe_params_agc0_calib_slope_bits >> 23) & 255)))))'
      sband_radio_params_rffe_params_agc0_calib_intrcpt:
        value: '((sband_radio_params_rffe_params_agc0_calib_intrcpt_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_agc0_calib_intrcpt_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_agc0_calib_intrcpt_bits >> 23) & 255) >= 127 ? (1.0
          + (sband_radio_params_rffe_params_agc0_calib_intrcpt_bits & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_agc0_calib_intrcpt_bits
          >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_rffe_params_agc0_calib_intrcpt_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((sband_radio_params_rffe_params_agc0_calib_intrcpt_bits >> 23) & 255)))))'
      sband_radio_params_rffe_params_gain0_calib_slope:
        value: '((sband_radio_params_rffe_params_gain0_calib_slope_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_gain0_calib_slope_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_gain0_calib_slope_bits >> 23) & 255) >= 127 ? (1.0
          + (sband_radio_params_rffe_params_gain0_calib_slope_bits & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_gain0_calib_slope_bits
          >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_rffe_params_gain0_calib_slope_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((sband_radio_params_rffe_params_gain0_calib_slope_bits >> 23) & 255)))))'
      sband_radio_params_rffe_params_gain0_calib_intrcpt:
        value: '((sband_radio_params_rffe_params_gain0_calib_intrcpt_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rffe_params_gain0_calib_intrcpt_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rffe_params_gain0_calib_intrcpt_bits >> 23) & 255) >= 127 ? (1.0
          + (sband_radio_params_rffe_params_gain0_calib_intrcpt_bits & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rffe_params_gain0_calib_intrcpt_bits
          >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_rffe_params_gain0_calib_intrcpt_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((sband_radio_params_rffe_params_gain0_calib_intrcpt_bits >> 23) & 255)))))'
      sband_radio_params_gain_agc0_target:
        value: '((sband_radio_params_gain_agc0_target_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_gain_agc0_target_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_gain_agc0_target_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_gain_agc0_target_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_gain_agc0_target_bits >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_gain_agc0_target_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_gain_agc0_target_bits >> 23) & 255)))))'
      sband_radio_params_gain_gain0:
        value: '((sband_radio_params_gain_gain0_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_gain_gain0_bits >>
          23) & 255) == 0 ? 0.0 : (((sband_radio_params_gain_gain0_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_gain_gain0_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_gain_gain0_bits >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_gain_gain0_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_gain_gain0_bits >> 23) & 255)))))'
      sband_radio_params_gain_gain1:
        value: '((sband_radio_params_gain_gain1_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_gain_gain1_bits >>
          23) & 255) == 0 ? 0.0 : (((sband_radio_params_gain_gain1_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_gain_gain1_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_gain_gain1_bits >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_gain_gain1_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_gain_gain1_bits >> 23) & 255)))))'
      sband_radio_params_tx_fsk_conf_mod_index:
        value: '((sband_radio_params_tx_fsk_conf_mod_index_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_tx_fsk_conf_mod_index_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_tx_fsk_conf_mod_index_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_tx_fsk_conf_mod_index_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_tx_fsk_conf_mod_index_bits >> 23) & 255) - 127)) : (1.0 +
          (sband_radio_params_tx_fsk_conf_mod_index_bits & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_tx_fsk_conf_mod_index_bits
          >> 23) & 255)))))'
      sband_radio_params_tx_fsk_conf_shaping:
        value: '((sband_radio_params_tx_fsk_conf_shaping_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_tx_fsk_conf_shaping_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_tx_fsk_conf_shaping_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_tx_fsk_conf_shaping_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_tx_fsk_conf_shaping_bits >> 23) & 255) - 127)) : (1.0 + (sband_radio_params_tx_fsk_conf_shaping_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_tx_fsk_conf_shaping_bits >> 23) & 255)))))'
      sband_radio_params_rx_fsk_conf_mod_index:
        value: '((sband_radio_params_rx_fsk_conf_mod_index_bits >> 31) == 1 ? -1.0 : 1.0) * (((sband_radio_params_rx_fsk_conf_mod_index_bits
          >> 23) & 255) == 0 ? 0.0 : (((sband_radio_params_rx_fsk_conf_mod_index_bits >> 23) & 255) >= 127 ? (1.0 + (sband_radio_params_rx_fsk_conf_mod_index_bits
          & 8388607) / 8388608.0) * (1 << (((sband_radio_params_rx_fsk_conf_mod_index_bits >> 23) & 255) - 127)) : (1.0 +
          (sband_radio_params_rx_fsk_conf_mod_index_bits & 8388607) / 8388608.0) / (1 << (127 - ((sband_radio_params_rx_fsk_conf_mod_index_bits
          >> 23) & 255)))))'
      thermal_monitor_params_uhf_shutdown_temperature:
        value: '((thermal_monitor_params_uhf_shutdown_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_uhf_shutdown_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_uhf_shutdown_temperature_bits >> 23) & 255) >= 127 ? (1.0 +
          (thermal_monitor_params_uhf_shutdown_temperature_bits & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_uhf_shutdown_temperature_bits
          >> 23) & 255) - 127)) : (1.0 + (thermal_monitor_params_uhf_shutdown_temperature_bits & 8388607) / 8388608.0) / (1
          << (127 - ((thermal_monitor_params_uhf_shutdown_temperature_bits >> 23) & 255)))))'
      thermal_monitor_params_uhf_enable_temperature:
        value: '((thermal_monitor_params_uhf_enable_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_uhf_enable_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_uhf_enable_temperature_bits >> 23) & 255) >= 127 ? (1.0 + (thermal_monitor_params_uhf_enable_temperature_bits
          & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_uhf_enable_temperature_bits >> 23) & 255) - 127)) : (1.0
          + (thermal_monitor_params_uhf_enable_temperature_bits & 8388607) / 8388608.0) / (1 << (127 - ((thermal_monitor_params_uhf_enable_temperature_bits
          >> 23) & 255)))))'
      thermal_monitor_params_sband_shutdown_temperature:
        value: '((thermal_monitor_params_sband_shutdown_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_sband_shutdown_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_sband_shutdown_temperature_bits >> 23) & 255) >= 127 ? (1.0
          + (thermal_monitor_params_sband_shutdown_temperature_bits & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_sband_shutdown_temperature_bits
          >> 23) & 255) - 127)) : (1.0 + (thermal_monitor_params_sband_shutdown_temperature_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((thermal_monitor_params_sband_shutdown_temperature_bits >> 23) & 255)))))'
      thermal_monitor_params_sband_enable_temperature:
        value: '((thermal_monitor_params_sband_enable_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_sband_enable_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_sband_enable_temperature_bits >> 23) & 255) >= 127 ? (1.0 +
          (thermal_monitor_params_sband_enable_temperature_bits & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_sband_enable_temperature_bits
          >> 23) & 255) - 127)) : (1.0 + (thermal_monitor_params_sband_enable_temperature_bits & 8388607) / 8388608.0) / (1
          << (127 - ((thermal_monitor_params_sband_enable_temperature_bits >> 23) & 255)))))'
      thermal_monitor_params_pcb_shutdown_temperature:
        value: '((thermal_monitor_params_pcb_shutdown_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_pcb_shutdown_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_pcb_shutdown_temperature_bits >> 23) & 255) >= 127 ? (1.0 +
          (thermal_monitor_params_pcb_shutdown_temperature_bits & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_pcb_shutdown_temperature_bits
          >> 23) & 255) - 127)) : (1.0 + (thermal_monitor_params_pcb_shutdown_temperature_bits & 8388607) / 8388608.0) / (1
          << (127 - ((thermal_monitor_params_pcb_shutdown_temperature_bits >> 23) & 255)))))'
      thermal_monitor_params_pcb_enable_temperature:
        value: '((thermal_monitor_params_pcb_enable_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_pcb_enable_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_pcb_enable_temperature_bits >> 23) & 255) >= 127 ? (1.0 + (thermal_monitor_params_pcb_enable_temperature_bits
          & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_pcb_enable_temperature_bits >> 23) & 255) - 127)) : (1.0
          + (thermal_monitor_params_pcb_enable_temperature_bits & 8388607) / 8388608.0) / (1 << (127 - ((thermal_monitor_params_pcb_enable_temperature_bits
          >> 23) & 255)))))'
      thermal_monitor_params_min_valid_temperature:
        value: '((thermal_monitor_params_min_valid_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_min_valid_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_min_valid_temperature_bits >> 23) & 255) >= 127 ? (1.0 + (thermal_monitor_params_min_valid_temperature_bits
          & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_min_valid_temperature_bits >> 23) & 255) - 127)) : (1.0
          + (thermal_monitor_params_min_valid_temperature_bits & 8388607) / 8388608.0) / (1 << (127 - ((thermal_monitor_params_min_valid_temperature_bits
          >> 23) & 255)))))'
      thermal_monitor_params_max_valid_temperature:
        value: '((thermal_monitor_params_max_valid_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((thermal_monitor_params_max_valid_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((thermal_monitor_params_max_valid_temperature_bits >> 23) & 255) >= 127 ? (1.0 + (thermal_monitor_params_max_valid_temperature_bits
          & 8388607) / 8388608.0) * (1 << (((thermal_monitor_params_max_valid_temperature_bits >> 23) & 255) - 127)) : (1.0
          + (thermal_monitor_params_max_valid_temperature_bits & 8388607) / 8388608.0) / (1 << (127 - ((thermal_monitor_params_max_valid_temperature_bits
          >> 23) & 255)))))'
  ring_buffer_logs_packet:
    seq:
      - id: ring_buffer_log_result_timestamp_time_src
        type: u1
        enum: time_src_t
      - id: ring_buffer_log_result_timestamp_time_ms
        type: u8
      - id: ring_buffer_log_result_log
        type: strz
        encoding: UTF-8
  disk_raw_read_resp_packet:
    seq:
      - id: storage_read_size
        type: u4
      - id: storage_read_result
        size: storage_read_size
  ota_resp_packet:
    seq:
      - id: ota_response_session
        type: u1
      - id: ota_response_status
        type: u1
        enum: ota_status_t
      - id: ota_response_ack
        type: u4
  ota_sessions_info_packet:
    seq:
      - id: ota_session_info_session
        type: u1
      - id: ota_session_info_destination
        type: u1
        enum: ota_subsys_t
      - id: ota_session_info_slot
        type: u1
      - id: ota_session_info_active
        type: b1
      - id: ota_session_info_applied
        type: b1
      - id: ota_session_info_total_size
        type: b32
      - id: ota_session_info_ack
        type: b32
      - id: ota_session_info_time_src
        type: b8
        enum: time_src_t
      - id: ota_session_info_time_tm_sec
        type: b8
      - id: ota_session_info_time_tm_min
        type: b8
      - id: ota_session_info_time_tm_hour
        type: b8
      - id: ota_session_info_time_tm_mday
        type: b8
      - id: ota_session_info_time_tm_mon
        type: b8
      - id: ota_session_info_time_tm_year
        type: b16
      - id: ota_session_info_time_tm_wday
        type: b8
      - id: ota_session_info_time_tm_yday
        type: b8
      - id: ota_session_info_time_tm_isdst
        type: b8
        enum: dts_t
    instances:
      ota_session_sha256:
        size: 32
        pos: 22
      ota_session_name:
        type: strz
        encoding: UTF-8
        pos: 54
  eps_telemetry_packet:
    seq:
      - id: iidiode_out
        type: f4
        doc: 'BCR output current. Uncalibrated equation: 0.014662757 x ADC Count (A)'
      - id: vidiode_out
        type: f4
        doc: 'BCR output voltage. Uncalibrated equation: 0.008993157 x ADC Count (V)'
      - id: i3v3_drw
        type: f4
        doc: '3V3 Current Draw of EPS. Uncalibrated equation: 0.001327547 x ADC Count (A)'
      - id: i5v_drw
        type: f4
        doc: '5V Current Draw of EPS. Uncalibrated equation: 0.001327547 x ADC Count (A)'
      - id: ipcm12v
        type: f4
        doc: 'Output Current of 12V Bus. Uncalibrated equation: 0.002066632361 x ADC Count (A)'
      - id: vpcm12v
        type: f4
        doc: 'Output Voltage of 12V Bus. Uncalibrated equation: 0.01349 x ADC Count (V)'
      - id: ipcmbatv
        type: f4
        doc: 'Output Current of Battery Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: vpcmbatv
        type: f4
        doc: 'Output Voltage of Battery Bus. Uncalibrated equation: 0.008978 x ADC Count (V)'
      - id: ipcm5v
        type: f4
        doc: 'Output Current of 5V Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: vpcm5v
        type: f4
        doc: 'Output Voltage of 5V Bus. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: ipcm3v3
        type: f4
        doc: 'Output Current of 3.3V Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: vpcm3v3
        type: f4
        doc: 'Output Voltage of 3.3V Bus. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: vsw4
        type: f4
        doc: 'Output Voltage Switch 4. Uncalibrated equation: 0.008993 x ADC Count (V)'
      - id: isw4
        type: f4
        doc: 'Output Current Switch 4. Uncalibrated equation: 0.006239 x ADC Count (A)'
      - id: vsw5
        type: f4
        doc: 'Output Voltage Switch 5. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: isw5
        type: f4
        doc: 'Output Current Switch 5. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: vsw6
        type: f4
        doc: 'Output Voltage Switch 6. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: isw6
        type: f4
        doc: 'Output Current Switch 6. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: vsw7
        type: f4
        doc: 'Output Voltage Switch 7. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: isw7
        type: f4
        doc: 'Output Current Switch 7. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: vsw8
        type: f4
        doc: 'Output Voltage Switch 8. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: isw8
        type: f4
        doc: 'Output Current Switch 8. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: vsw9
        type: f4
        doc: 'Output Voltage Switch 9. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: isw9
        type: f4
        doc: 'Output Current Switch 9. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: vsw10
        type: f4
        doc: 'Output Voltage Switch 10. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: isw10
        type: f4
        doc: 'Output Current Switch 10. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: tbrd
        type: f4
        doc: 'Motherboard Temperature. Uncalibrated equation: (0.372434 x ADC Count) - 273.15 (°C)'
      - id: vbcr1
        type: f4
        doc: 'Voltage feeding BCR1. Uncalibrated Conversion Equation: 0.0322581 x ADC Count (V)'
      - id: ibcr1a
        type: f4
        doc: 'Current BCR1, Connector SA1A. Uncalibrated Conversion Equation: 0.0009775 x ADC Count (A)'
      - id: ibcr1b
        type: f4
        doc: 'Current BCR1, Connector SA1B. Uncalibrated Conversion Equation: 0.0009775 x ADC Count (A)'
      - id: tbcr1a
        type: f4
        doc: 'Array Temp, Connector SA1A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr1b
        type: f4
        doc: 'Array Temp, Connector SA1B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr2
        type: f4
        doc: 'Voltage feeding BCR2. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: ibcr2a
        type: f4
        doc: 'Current BCR2, Connector SA2A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr2b
        type: f4
        doc: 'Current BCR2, Connector SA2B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr2a
        type: f4
        doc: 'Array Temp, Connector SA2A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr2b
        type: f4
        doc: 'Array Temp, Connector SA2B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr3
        type: f4
        doc: 'Voltage feeding BCR3. Uncalibrated equation: 0.0099706 x ADC Count (V)'
      - id: ibcr3a
        type: f4
        doc: 'Current BCR3, Connector SA3A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr3b
        type: f4
        doc: 'Current BCR3, Connector SA3B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr3a
        type: f4
        doc: 'Array Temp, Connector SA3A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr3b
        type: f4
        doc: 'Array Temp, Connector SA3B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr4
        type: f4
        doc: 'Voltage feeding BCR4. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: ibcr4a
        type: f4
        doc: 'Current BCR4, Connector SA4A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr4b
        type: f4
        doc: 'Current BCR4, Connector SA4B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr4a
        type: f4
        doc: 'Array Temp, Connector SA4A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr4b
        type: f4
        doc: 'Array Temp, Connector SA4B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr5
        type: f4
        doc: 'Voltage feeding BCR5. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: ibcr5a
        type: f4
        doc: 'Current BCR5, Connector SA5A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr5b
        type: f4
        doc: 'Current BCR5, Connector SA5B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr5a
        type: f4
        doc: 'Array Temp, Connector SA5A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr5b
        type: f4
        doc: 'Array Temp, Connector SA5B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr6
        type: f4
        doc: 'Voltage feeding BCR6. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: ibcr6a
        type: f4
        doc: 'Current BCR6, Connector SA6A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr6b
        type: f4
        doc: 'Current BCR6, Connector SA6B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr6a
        type: f4
        doc: 'Array Temp, Connector SA6A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr6b
        type: f4
        doc: 'Array Temp, Connector SA6B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr7
        type: f4
        doc: 'Voltage feeding BCR7. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: ibcr7a
        type: f4
        doc: 'Current BCR7, Connector SA7A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr7b
        type: f4
        doc: 'Current BCR7, Connector SA7B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr7a
        type: f4
        doc: 'Array Temp, Connector SA7A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr7b
        type: f4
        doc: 'Array Temp, Connector SA7B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr8
        type: f4
        doc: 'Voltage feeding BCR8. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: ibcr8a
        type: f4
        doc: 'Current BCR8, Connector SA8A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr8b
        type: f4
        doc: 'Current BCR8, Connector SA8B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr8a
        type: f4
        doc: 'Array Temp, Connector SA8A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr8b
        type: f4
        doc: 'Array Temp, Connector SA8B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: vbcr9
        type: f4
        doc: 'Voltage feeding BCR9. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: ibcr9a
        type: f4
        doc: 'Current BCR9, Connector SA9A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: ibcr9b
        type: f4
        doc: 'Current BCR9, Connector SA9B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: tbcr9a
        type: f4
        doc: 'Array Temp, Connector SA9A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tbcr9b
        type: f4
        doc: 'Array Temp, Connector SA9B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: tlm_tbrd_db
        type: f4
        doc: 'Daughterboard Temperature. Uncalibrated equation: (0.372434 x ADC Count) - 273.15 (°C)'
  eps_status_packet:
    seq:
      - id: eps_board_status
        type: u4
      - id: eps_last_error
        type: u4
      - id: eps_version
        type: u4
      - id: eps_checksum
        type: u4
      - id: eps_revision
        type: u4
      - id: eps_communications_watchdog_period
        type: u2
      - id: eps_number_of_brownout_resets
        type: u4
      - id: eps_number_of_auto_software_resets
        type: u4
      - id: eps_number_of_manual_resets
        type: u4
      - id: eps_number_of_comms_wdt_resets
        type: u2
      - id: eps_actual_state_of_all_pdms
        type: u4
      - id: eps_expected_state_of_all_pdms
        type: u4
      - id: eps_initial_state_of_all_pdms
        type: u4
      - id: eps_pdm_4_actual_status
        type: u2
      - id: eps_pdm_4_timer_limit
        type: u2
      - id: eps_pdm_4_current_timer_value
        type: u2
      - id: eps_pdm_5_actual_status
        type: u2
      - id: eps_pdm_5_timer_limit
        type: u2
      - id: eps_pdm_5_current_timer_value
        type: u2
      - id: eps_pdm_6_actual_status
        type: u2
      - id: eps_pdm_6_timer_limit
        type: u2
      - id: eps_pdm_6_current_timer_value
        type: u2
      - id: eps_pdm_7_actual_status
        type: u2
      - id: eps_pdm_7_timer_limit
        type: u2
      - id: eps_pdm_7_current_timer_value
        type: u2
      - id: eps_pdm_8_actual_status
        type: u2
      - id: eps_pdm_8_timer_limit
        type: u2
      - id: eps_pdm_8_current_timer_value
        type: u2
      - id: eps_pdm_9_actual_status
        type: u2
      - id: eps_pdm_9_timer_limit
        type: u2
      - id: eps_pdm_9_current_timer_value
        type: u2
      - id: eps_pdm_10_actual_status
        type: u2
      - id: eps_pdm_10_timer_limit
        type: u2
      - id: eps_pdm_10_current_timer_value
        type: u2
  subsystems_states_packet:
    seq:
      - id: eps_state
        type: b2
        enum: subsys_operational_state
      - id: eps_error_code_raw
        type: b32
      - id: adcs_state
        type: b2
        enum: subsys_operational_state
      - id: adcs_error_code_raw
        type: b32
      - id: gnss_state
        type: b2
        enum: subsys_operational_state
      - id: gnss_error_code_raw
        type: b32
      - id: clk_tree_state
        type: b2
        enum: subsys_operational_state
      - id: clk_tree_error_code
        type: s4
      - id: gnss_eth_state
        type: b2
        enum: subsys_operational_state
      - id: gnss_eth_error_code_raw
        type: b32
      - id: payload_state
        type: b2
        enum: subsys_operational_state
      - id: payload_error_code_raw
        type: b32
    instances:
      eps_error_code:
        value: 'eps_error_code_raw >= 2147483648 ? eps_error_code_raw - 4294967296 : eps_error_code_raw'
      adcs_error_code:
        value: 'adcs_error_code_raw >= 2147483648 ? adcs_error_code_raw - 4294967296 : adcs_error_code_raw'
      gnss_error_code:
        value: 'gnss_error_code_raw >= 2147483648 ? gnss_error_code_raw - 4294967296 : gnss_error_code_raw'
      gnss_eth_error_code:
        value: 'gnss_eth_error_code_raw >= 2147483648 ? gnss_eth_error_code_raw - 4294967296 : gnss_eth_error_code_raw'
      payload_error_code:
        value: 'payload_error_code_raw >= 2147483648 ? payload_error_code_raw - 4294967296 : payload_error_code_raw'
  bat_status_packet:
    seq:
      - id: bat_board_status
        type: u2
      - id: bat_last_error
        type: u2
      - id: bat_version
        type: u2
      - id: bat_checksum
        type: u2
      - id: bat_number_of_brownout_resets
        type: u2
      - id: bat_number_of_auto_software_resets
        type: u4
      - id: bat_number_of_manual_resets
        type: u2
      - id: bat_heater_controller_status
        type: u2
  bat_tlm_packet:
    seq:
      - id: bat_vbat
        type: f4
      - id: bat_ibat
        type: f4
      - id: bat_idirbat
        type: b1
        enum: bat_charging_state
      - id: bat_tbrd_bits
        type: b32
      - id: bat_ipcm5v_bits
        type: b32
      - id: bat_vpcm5v_bits
        type: b32
      - id: bat_ipcm3v3_bits
        type: b32
      - id: bat_vpcm3v3_bits
        type: b32
      - id: bat_tbat1_bits
        type: b32
      - id: bat_hbat1
        type: b1
      - id: bat_tbat2_bits
        type: b32
      - id: bat_hbat2
        type: b1
      - id: bat_tbat3_bits
        type: b32
      - id: bat_hbat3
        type: b1
      - id: bat_tbat4_bits
        type: b32
      - id: bat_hbat4
        type: b1
    instances:
      bat_tbrd:
        value: '((bat_tbrd_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tbrd_bits >> 23) & 255) == 0 ? 0.0 : (((bat_tbrd_bits >>
          23) & 255) >= 127 ? (1.0 + (bat_tbrd_bits & 8388607) / 8388608.0) * (1 << (((bat_tbrd_bits >> 23) & 255) - 127))
          : (1.0 + (bat_tbrd_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_tbrd_bits >> 23) & 255)))))'
      bat_ipcm5v:
        value: '((bat_ipcm5v_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_ipcm5v_bits >> 23) & 255) == 0 ? 0.0 : (((bat_ipcm5v_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_ipcm5v_bits & 8388607) / 8388608.0) * (1 << (((bat_ipcm5v_bits >> 23) & 255)
          - 127)) : (1.0 + (bat_ipcm5v_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_ipcm5v_bits >> 23) & 255)))))'
      bat_vpcm5v:
        value: '((bat_vpcm5v_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_vpcm5v_bits >> 23) & 255) == 0 ? 0.0 : (((bat_vpcm5v_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_vpcm5v_bits & 8388607) / 8388608.0) * (1 << (((bat_vpcm5v_bits >> 23) & 255)
          - 127)) : (1.0 + (bat_vpcm5v_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_vpcm5v_bits >> 23) & 255)))))'
      bat_ipcm3v3:
        value: '((bat_ipcm3v3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_ipcm3v3_bits >> 23) & 255) == 0 ? 0.0 : (((bat_ipcm3v3_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_ipcm3v3_bits & 8388607) / 8388608.0) * (1 << (((bat_ipcm3v3_bits >> 23) & 255)
          - 127)) : (1.0 + (bat_ipcm3v3_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_ipcm3v3_bits >> 23) & 255)))))'
      bat_vpcm3v3:
        value: '((bat_vpcm3v3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_vpcm3v3_bits >> 23) & 255) == 0 ? 0.0 : (((bat_vpcm3v3_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_vpcm3v3_bits & 8388607) / 8388608.0) * (1 << (((bat_vpcm3v3_bits >> 23) & 255)
          - 127)) : (1.0 + (bat_vpcm3v3_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_vpcm3v3_bits >> 23) & 255)))))'
      bat_tbat1:
        value: '((bat_tbat1_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tbat1_bits >> 23) & 255) == 0 ? 0.0 : (((bat_tbat1_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_tbat1_bits & 8388607) / 8388608.0) * (1 << (((bat_tbat1_bits >> 23) & 255) -
          127)) : (1.0 + (bat_tbat1_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_tbat1_bits >> 23) & 255)))))'
      bat_tbat2:
        value: '((bat_tbat2_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tbat2_bits >> 23) & 255) == 0 ? 0.0 : (((bat_tbat2_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_tbat2_bits & 8388607) / 8388608.0) * (1 << (((bat_tbat2_bits >> 23) & 255) -
          127)) : (1.0 + (bat_tbat2_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_tbat2_bits >> 23) & 255)))))'
      bat_tbat3:
        value: '((bat_tbat3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tbat3_bits >> 23) & 255) == 0 ? 0.0 : (((bat_tbat3_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_tbat3_bits & 8388607) / 8388608.0) * (1 << (((bat_tbat3_bits >> 23) & 255) -
          127)) : (1.0 + (bat_tbat3_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_tbat3_bits >> 23) & 255)))))'
      bat_tbat4:
        value: '((bat_tbat4_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tbat4_bits >> 23) & 255) == 0 ? 0.0 : (((bat_tbat4_bits
          >> 23) & 255) >= 127 ? (1.0 + (bat_tbat4_bits & 8388607) / 8388608.0) * (1 << (((bat_tbat4_bits >> 23) & 255) -
          127)) : (1.0 + (bat_tbat4_bits & 8388607) / 8388608.0) / (1 << (127 - ((bat_tbat4_bits >> 23) & 255)))))'
  adcs_cubesense_tlm_packet:
    seq:
      - id: adcs_cubesense_mcu_current
        type: f4
      - id: adcs_cubesense_mcu_voltage
        type: f4
      - id: adcs_cubesense_mcu_temperature
        type: f4
      - id: adcs_cubesense_cam_current
        type: f4
      - id: adcs_cubesense_sram_current
        type: f4
      - id: adcs_cubesense_cam_max_current
        type: f4
      - id: adcs_cubesense_sram_max_current
        type: f4
      - id: adcs_cubesense_cam_overcurrent
        type: b1
      - id: adcs_cubesense_sram_overcurrent
        type: b1
      - id: adcs_cubesense_cam_light_threshold
        type: b16
      - id: adcs_cubesense_cam_auto_adjust
        type: b1
      - id: adcs_cubesense_cam_exposure
        type: b16
      - id: adcs_cubesense_cam_agc
        type: b8
      - id: adcs_cubesense_cam_blue_gain
        type: b8
      - id: adcs_cubesense_cam_red_gain
        type: b8
  adcs_cubecomputer_tlm_packet:
    seq:
      - id: adcs_cubecomputer_selected_nodes_wheels
        type: b1
      - id: adcs_cubecomputer_selected_nodes_mag
        type: b1
      - id: adcs_cubecomputer_selected_nodes_fss
        type: b1
      - id: adcs_cubecomputer_selected_nodes_gyro
        type: b1
      - id: adcs_cubecomputer_selected_nodes_gnss
        type: b1
      - id: adcs_pwr_rwl0
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel0 power state
      - id: adcs_pwr_rwl1
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel1 power state
      - id: adcs_pwr_rwl2
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel2 power state
      - id: adcs_pwr_mag0
        type: b3
        enum: adcs_power_state
        doc: MAG0 power state
      - id: adcs_pwr_gyro0
        type: b3
        enum: adcs_power_state
        doc: GYRO power state
      - id: adcs_pwr_gyro1
        type: b3
        enum: adcs_power_state
        doc: GYR1 power state
      - id: adcs_pwr_fss0
        type: b3
        enum: adcs_power_state
        doc: SUN0 power state
      - id: adcs_cubecomputer_port_diagnostics_global_error_code
        type: b32
      - id: adcs_cubecomputer_port_diagnostics_none_expected
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_none_discovered_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_expected_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_config_persist_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor4_error_code
        type: u4
      - id: adcs_cubecomputer_port_diagnostics_sensor4_unexpected_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor4_comms_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor4_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor4_serial_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor4_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor4_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor4_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor8_error_code
        type: b32
      - id: adcs_cubecomputer_port_diagnostics_sensor8_unexpected_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor8_comms_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor8_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor8_serial_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor8_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor8_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_sensor8_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel1_error_code
        type: b32
      - id: adcs_cubecomputer_port_diagnostics_wheel1_unexpected_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel1_comms_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel1_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel1_serial_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel1_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel1_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel1_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel2_error_code
        type: b32
      - id: adcs_cubecomputer_port_diagnostics_wheel2_unexpected_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel2_comms_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel2_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel2_serial_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel2_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel2_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel2_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel3_error_code
        type: b32
      - id: adcs_cubecomputer_port_diagnostics_wheel3_unexpected_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel3_comms_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel3_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel3_serial_match_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel3_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel3_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_port_diagnostics_wheel3_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_mag_mcu_temp_bits
        type: b32
      - id: adcs_cubecomputer_mag_mcu_current_bits
        type: b32
      - id: adcs_cubecomputer_mag_mcu_voltage_bits
        type: b32
      - id: adcs_cubecomputer_mag_primary_temp_bits
        type: b32
      - id: adcs_cubecomputer_mag_red_temp_bits
        type: b32
      - id: adcs_cubecomputer_gnss_uart_bytes_recv
        type: b32
      - id: adcs_cubecomputer_gnss_uart_error_flags
        type: b32
      - id: adcs_cubecomputer_gnss_secs
        type: b32
      - id: adcs_cubecomputer_gnss_nsecs
        type: b32
      - id: adcs_cubecomputer_gnss_pos_ecef_x_bits
        type: b32
      - id: adcs_cubecomputer_gnss_pos_ecef_y_bits
        type: b32
      - id: adcs_cubecomputer_gnss_pos_ecef_z_bits
        type: b32
      - id: adcs_cubecomputer_gnss_vel_ecef_x_bits
        type: b32
      - id: adcs_cubecomputer_gnss_vel_ecef_y_bits
        type: b32
      - id: adcs_cubecomputer_gnss_vel_ecef_z_bits
        type: b32
      - id: adcs_cubecomputer_gnss_gnss_secs
        type: b32
      - id: adcs_cubecomputer_gnss_gnss_nsecs
        type: b32
      - id: adcs_cubecomputer_gnss_valid
        type: b1
    instances:
      adcs_cubecomputer_mag_mcu_temp:
        value: '((adcs_cubecomputer_mag_mcu_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_mag_mcu_temp_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_mag_mcu_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_mag_mcu_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_mag_mcu_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_mag_mcu_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_mag_mcu_temp_bits >> 23) & 255)))))'
      adcs_cubecomputer_mag_mcu_current:
        value: '((adcs_cubecomputer_mag_mcu_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_mag_mcu_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_mag_mcu_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_mag_mcu_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_mag_mcu_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_mag_mcu_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_mag_mcu_current_bits >> 23) & 255)))))'
      adcs_cubecomputer_mag_mcu_voltage:
        value: '((adcs_cubecomputer_mag_mcu_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_mag_mcu_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_mag_mcu_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_mag_mcu_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_mag_mcu_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_mag_mcu_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_mag_mcu_voltage_bits >> 23) & 255)))))'
      adcs_cubecomputer_mag_primary_temp:
        value: '((adcs_cubecomputer_mag_primary_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_mag_primary_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_mag_primary_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_mag_primary_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_mag_primary_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_mag_primary_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_mag_primary_temp_bits >> 23) & 255)))))'
      adcs_cubecomputer_mag_red_temp:
        value: '((adcs_cubecomputer_mag_red_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_mag_red_temp_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_mag_red_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_mag_red_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_mag_red_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_mag_red_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_mag_red_temp_bits >> 23) & 255)))))'
      adcs_cubecomputer_gnss_pos_ecef_x:
        value: '((adcs_cubecomputer_gnss_pos_ecef_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_gnss_pos_ecef_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_gnss_pos_ecef_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_gnss_pos_ecef_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_gnss_pos_ecef_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_gnss_pos_ecef_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_gnss_pos_ecef_x_bits >> 23) & 255)))))'
      adcs_cubecomputer_gnss_pos_ecef_y:
        value: '((adcs_cubecomputer_gnss_pos_ecef_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_gnss_pos_ecef_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_gnss_pos_ecef_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_gnss_pos_ecef_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_gnss_pos_ecef_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_gnss_pos_ecef_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_gnss_pos_ecef_y_bits >> 23) & 255)))))'
      adcs_cubecomputer_gnss_pos_ecef_z:
        value: '((adcs_cubecomputer_gnss_pos_ecef_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_gnss_pos_ecef_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_gnss_pos_ecef_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_gnss_pos_ecef_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_gnss_pos_ecef_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_gnss_pos_ecef_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_gnss_pos_ecef_z_bits >> 23) & 255)))))'
      adcs_cubecomputer_gnss_vel_ecef_x:
        value: '((adcs_cubecomputer_gnss_vel_ecef_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_gnss_vel_ecef_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_gnss_vel_ecef_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_gnss_vel_ecef_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_gnss_vel_ecef_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_gnss_vel_ecef_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_gnss_vel_ecef_x_bits >> 23) & 255)))))'
      adcs_cubecomputer_gnss_vel_ecef_y:
        value: '((adcs_cubecomputer_gnss_vel_ecef_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_gnss_vel_ecef_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_gnss_vel_ecef_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_gnss_vel_ecef_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_gnss_vel_ecef_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_gnss_vel_ecef_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_gnss_vel_ecef_y_bits >> 23) & 255)))))'
      adcs_cubecomputer_gnss_vel_ecef_z:
        value: '((adcs_cubecomputer_gnss_vel_ecef_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_gnss_vel_ecef_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_gnss_vel_ecef_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_gnss_vel_ecef_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_gnss_vel_ecef_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_gnss_vel_ecef_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_gnss_vel_ecef_z_bits >> 23) & 255)))))'
  telemetry_mission_settings_packet:
    seq:
      - id: telemetry_mission_settings_antenna_tcc_uhf_gpio_deploy_period_secs
        type: u4
      - id: telemetry_mission_settings_antenna_tcc_uhf_eps_deploy_period_secs
        type: u4
      - id: telemetry_mission_settings_antenna_payload_uhf_eps_deploy_period_secs
        type: u4
      - id: telemetry_mission_settings_solar_panels_deploy_period_secs
        type: u4
      - id: telemetry_mission_settings_uhf_tlm_period_secs
        type: u4
      - id: telemetry_mission_settings_sband_tlm_period_secs
        type: u4
      - id: telemetry_mission_settings_satellite_commissioned
        type: b1
  adcs_wheels_tlm_packet:
    seq:
      - id: adcs_wheel_x_tlm_health_current
        type: f4
        doc: Battery Current (A)
      - id: adcs_wheel_x_tlm_health_voltage
        type: f4
        doc: Battery Voltage at input (V)
      - id: adcs_wheel_x_tlm_health_driver_voltage
        type: f4
        doc: Battery Voltage at driver (V)
      - id: adcs_wheel_x_tlm_health_digital_current
        type: f4
        doc: Current of the 3.3V line (A))
      - id: adcs_wheel_x_tlm_health_mcu_temperature
        type: f4
        doc: MCU temperature
      - id: adcs_wheel_x_tlm_health_wdg_cnt_0
        type: u1
        doc: Watchdog count [1]
      - id: adcs_wheel_x_tlm_health_wdg_cnt_1
        type: u1
        doc: Watchdog count [1]
      - id: adcs_wheel_x_tlm_health_wdg_cnt_2
        type: u1
        doc: Watchdog count [2]
      - id: adcs_wheel_x_tlm_health_wdg_cnt_3
        type: u1
        doc: Watchdog count [3]
      - id: adcs_wheel_x_tlm_health_wdg_cnt_4
        type: u1
        doc: Watchdog count [4]
      - id: adcs_wheel_x_tlm_tlm_speed
        type: f4
        doc: Wheel speed (RPM)
      - id: adcs_wheel_x_tlm_tlm_speed_backup
        type: f4
        doc: Wheel backup speed (RPM)
      - id: adcs_wheel_x_tlm_tlm_speed_ref
        type: f4
        doc: Wheel reference speed (RPM)
      - id: adcs_wheel_x_tlm_tlm_battery_current
        type: f4
        doc: Battery current (A)
      - id: adcs_wheel_x_tlm_tlm_position
        type: s4
        doc: Wheel position (rotations)
      - id: adcs_wheel_x_tlm_tlm_distance_ref
        type: s4
        doc: Wheel distance set point (rotations)
      - id: adcs_wheel_x_tlm_tlm_torque
        type: f4
        doc: Wheel torque (Nm)
      - id: adcs_wheel_x_tlm_tlm_coil_current
        type: f4
        doc: Current applied to motor coils (A)
      - id: adcs_wheel_x_tlm_tlm_stator_temp
        type: f4
        doc: Temperature of stator (C)
      - id: adcs_wheel_x_tlm_tlm_ctrl_mode
        type: b2
        enum: adcs_reaction_wheel_mode
        doc: Control mode
      - id: adcs_wheel_x_tlm_tlm_data_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel data error state
      - id: adcs_wheel_x_tlm_tlm_pos_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel position data error state
      - id: adcs_wheel_x_tlm_tlm_torque_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel torque data error state
      - id: adcs_wheel_x_tlm_tlm_status_invalid_telemetry
        type: b1
      - id: adcs_wheel_x_tlm_tlm_status_invalid_telecommand
        type: b1
      - id: adcs_wheel_x_tlm_tlm_status_encoder_error
        type: b1
      - id: adcs_wheel_x_tlm_tlm_status_uart_error
        type: b1
      - id: adcs_wheel_x_tlm_tlm_status_i2c_error
        type: b1
      - id: adcs_wheel_x_tlm_tlm_status_can_error
        type: b1
      - id: adcs_wheel_x_tlm_tlm_status_config_error
        type: b1
      - id: adcs_wheel_x_tlm_tlm_status_speed_error
        type: b1
      - id: adcs_wheel_y_tlm_health_current_bits
        type: b32
        doc: Battery Current (A)
      - id: adcs_wheel_y_tlm_health_voltage_bits
        type: b32
        doc: Battery Voltage at input (V)
      - id: adcs_wheel_y_tlm_health_driver_voltage_bits
        type: b32
        doc: Battery Voltage at driver (V)
      - id: adcs_wheel_y_tlm_health_digital_current_bits
        type: b32
        doc: Current of the 3.3V line (A))
      - id: adcs_wheel_y_tlm_health_mcu_temperature_bits
        type: b32
        doc: MCU temperature
      - id: adcs_wheel_y_tlm_health_wdg_cnt_0
        type: b8
        doc: Watchdog count [1]
      - id: adcs_wheel_y_tlm_health_wdg_cnt_1
        type: b8
        doc: Watchdog count [1]
      - id: adcs_wheel_y_tlm_health_wdg_cnt_2
        type: b8
        doc: Watchdog count [2]
      - id: adcs_wheel_y_tlm_health_wdg_cnt_3
        type: b8
        doc: Watchdog count [3]
      - id: adcs_wheel_y_tlm_health_wdg_cnt_4
        type: b8
        doc: Watchdog count [4]
      - id: adcs_wheel_y_tlm_tlm_speed_bits
        type: b32
        doc: Wheel speed (RPM)
      - id: adcs_wheel_y_tlm_tlm_speed_backup_bits
        type: b32
        doc: Wheel backup speed (RPM)
      - id: adcs_wheel_y_tlm_tlm_speed_ref_bits
        type: b32
        doc: Wheel reference speed (RPM)
      - id: adcs_wheel_y_tlm_tlm_battery_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_y_tlm_tlm_position_raw
        type: b32
        doc: Wheel position (rotations)
      - id: adcs_wheel_y_tlm_tlm_distance_ref_raw
        type: b32
        doc: Wheel distance set point (rotations)
      - id: adcs_wheel_y_tlm_tlm_torque_bits
        type: b32
        doc: Wheel torque (Nm)
      - id: adcs_wheel_y_tlm_tlm_coil_current_bits
        type: b32
        doc: Current applied to motor coils (A)
      - id: adcs_wheel_y_tlm_tlm_stator_temp_bits
        type: b32
        doc: Temperature of stator (C)
      - id: adcs_wheel_y_tlm_tlm_ctrl_mode
        type: b2
        enum: adcs_reaction_wheel_mode
        doc: Control mode
      - id: adcs_wheel_y_tlm_tlm_data_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel data error state
      - id: adcs_wheel_y_tlm_tlm_pos_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel position data error state
      - id: adcs_wheel_y_tlm_tlm_torque_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel torque data error state
      - id: adcs_wheel_y_tlm_tlm_status_invalid_telemetry
        type: b1
      - id: adcs_wheel_y_tlm_tlm_status_invalid_telecommand
        type: b1
      - id: adcs_wheel_y_tlm_tlm_status_encoder_error
        type: b1
      - id: adcs_wheel_y_tlm_tlm_status_uart_error
        type: b1
      - id: adcs_wheel_y_tlm_tlm_status_i2c_error
        type: b1
      - id: adcs_wheel_y_tlm_tlm_status_can_error
        type: b1
      - id: adcs_wheel_y_tlm_tlm_status_config_error
        type: b1
      - id: adcs_wheel_y_tlm_tlm_status_speed_error
        type: b1
      - id: adcs_wheel_z_tlm_health_current_bits
        type: b32
        doc: Battery Current (A)
      - id: adcs_wheel_z_tlm_health_voltage_bits
        type: b32
        doc: Battery Voltage at input (V)
      - id: adcs_wheel_z_tlm_health_driver_voltage_bits
        type: b32
        doc: Battery Voltage at driver (V)
      - id: adcs_wheel_z_tlm_health_digital_current_bits
        type: b32
        doc: Current of the 3.3V line (A))
      - id: adcs_wheel_z_tlm_health_mcu_temperature_bits
        type: b32
        doc: MCU temperature
      - id: adcs_wheel_z_tlm_health_wdg_cnt_0
        type: b8
        doc: Watchdog count [1]
      - id: adcs_wheel_z_tlm_health_wdg_cnt_1
        type: b8
        doc: Watchdog count [1]
      - id: adcs_wheel_z_tlm_health_wdg_cnt_2
        type: b8
        doc: Watchdog count [2]
      - id: adcs_wheel_z_tlm_health_wdg_cnt_3
        type: b8
        doc: Watchdog count [3]
      - id: adcs_wheel_z_tlm_health_wdg_cnt_4
        type: b8
        doc: Watchdog count [4]
      - id: adcs_wheel_z_tlm_tlm_speed_bits
        type: b32
        doc: Wheel speed (RPM)
      - id: adcs_wheel_z_tlm_tlm_speed_backup_bits
        type: b32
        doc: Wheel backup speed (RPM)
      - id: adcs_wheel_z_tlm_tlm_speed_ref_bits
        type: b32
        doc: Wheel reference speed (RPM)
      - id: adcs_wheel_z_tlm_tlm_battery_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_z_tlm_tlm_position_raw
        type: b32
        doc: Wheel position (rotations)
      - id: adcs_wheel_z_tlm_tlm_distance_ref_raw
        type: b32
        doc: Wheel distance set point (rotations)
      - id: adcs_wheel_z_tlm_tlm_torque_bits
        type: b32
        doc: Wheel torque (Nm)
      - id: adcs_wheel_z_tlm_tlm_coil_current_bits
        type: b32
        doc: Current applied to motor coils (A)
      - id: adcs_wheel_z_tlm_tlm_stator_temp_bits
        type: b32
        doc: Temperature of stator (C)
      - id: adcs_wheel_z_tlm_tlm_ctrl_mode
        type: b2
        enum: adcs_reaction_wheel_mode
        doc: Control mode
      - id: adcs_wheel_z_tlm_tlm_data_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel data error state
      - id: adcs_wheel_z_tlm_tlm_pos_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel position data error state
      - id: adcs_wheel_z_tlm_tlm_torque_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel torque data error state
      - id: adcs_wheel_z_tlm_tlm_status_invalid_telemetry
        type: b1
      - id: adcs_wheel_z_tlm_tlm_status_invalid_telecommand
        type: b1
      - id: adcs_wheel_z_tlm_tlm_status_encoder_error
        type: b1
      - id: adcs_wheel_z_tlm_tlm_status_uart_error
        type: b1
      - id: adcs_wheel_z_tlm_tlm_status_i2c_error
        type: b1
      - id: adcs_wheel_z_tlm_tlm_status_can_error
        type: b1
      - id: adcs_wheel_z_tlm_tlm_status_config_error
        type: b1
      - id: adcs_wheel_z_tlm_tlm_status_speed_error
        type: b1
    instances:
      adcs_wheel_y_tlm_health_current:
        value: '((adcs_wheel_y_tlm_health_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_health_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_health_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_health_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_health_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_health_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_health_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_health_voltage:
        value: '((adcs_wheel_y_tlm_health_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_health_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_health_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_health_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_health_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_health_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_health_voltage_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_health_driver_voltage:
        value: '((adcs_wheel_y_tlm_health_driver_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_health_driver_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_health_driver_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_health_driver_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_health_driver_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_health_driver_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_health_driver_voltage_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_health_digital_current:
        value: '((adcs_wheel_y_tlm_health_digital_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_health_digital_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_health_digital_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_health_digital_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_health_digital_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_health_digital_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_health_digital_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_health_mcu_temperature:
        value: '((adcs_wheel_y_tlm_health_mcu_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_health_mcu_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_health_mcu_temperature_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_health_mcu_temperature_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_health_mcu_temperature_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_health_mcu_temperature_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_health_mcu_temperature_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_tlm_speed:
        value: '((adcs_wheel_y_tlm_tlm_speed_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_tlm_speed_bits >> 23) &
          255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_tlm_speed_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_tlm_speed_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_tlm_speed_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_tlm_speed_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_tlm_speed_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_tlm_speed_backup:
        value: '((adcs_wheel_y_tlm_tlm_speed_backup_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_tlm_speed_backup_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_tlm_speed_backup_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_tlm_speed_backup_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_tlm_speed_backup_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_tlm_speed_backup_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_tlm_speed_backup_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_tlm_speed_ref:
        value: '((adcs_wheel_y_tlm_tlm_speed_ref_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_tlm_speed_ref_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_tlm_speed_ref_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_tlm_speed_ref_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_tlm_speed_ref_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_tlm_speed_ref_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_tlm_speed_ref_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_tlm_battery_current:
        value: '((adcs_wheel_y_tlm_tlm_battery_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_tlm_battery_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_tlm_battery_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_tlm_battery_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_tlm_battery_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_tlm_battery_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_tlm_battery_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_tlm_position:
        value: 'adcs_wheel_y_tlm_tlm_position_raw >= 2147483648 ? adcs_wheel_y_tlm_tlm_position_raw - 4294967296 : adcs_wheel_y_tlm_tlm_position_raw'
      adcs_wheel_y_tlm_tlm_distance_ref:
        value: 'adcs_wheel_y_tlm_tlm_distance_ref_raw >= 2147483648 ? adcs_wheel_y_tlm_tlm_distance_ref_raw - 4294967296 :
          adcs_wheel_y_tlm_tlm_distance_ref_raw'
      adcs_wheel_y_tlm_tlm_torque:
        value: '((adcs_wheel_y_tlm_tlm_torque_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_tlm_torque_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_tlm_torque_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_tlm_torque_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_tlm_torque_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_tlm_torque_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_tlm_torque_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_tlm_coil_current:
        value: '((adcs_wheel_y_tlm_tlm_coil_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_tlm_coil_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_tlm_coil_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_tlm_coil_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_tlm_coil_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_tlm_coil_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_tlm_coil_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_tlm_stator_temp:
        value: '((adcs_wheel_y_tlm_tlm_stator_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_tlm_stator_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_tlm_stator_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_tlm_stator_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_tlm_stator_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_tlm_stator_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_tlm_stator_temp_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_health_current:
        value: '((adcs_wheel_z_tlm_health_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_health_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_health_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_health_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_health_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_health_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_health_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_health_voltage:
        value: '((adcs_wheel_z_tlm_health_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_health_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_health_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_health_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_health_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_health_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_health_voltage_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_health_driver_voltage:
        value: '((adcs_wheel_z_tlm_health_driver_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_health_driver_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_health_driver_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_health_driver_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_health_driver_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_health_driver_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_health_driver_voltage_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_health_digital_current:
        value: '((adcs_wheel_z_tlm_health_digital_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_health_digital_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_health_digital_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_health_digital_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_health_digital_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_health_digital_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_health_digital_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_health_mcu_temperature:
        value: '((adcs_wheel_z_tlm_health_mcu_temperature_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_health_mcu_temperature_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_health_mcu_temperature_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_health_mcu_temperature_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_health_mcu_temperature_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_health_mcu_temperature_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_health_mcu_temperature_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_tlm_speed:
        value: '((adcs_wheel_z_tlm_tlm_speed_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_tlm_speed_bits >> 23) &
          255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_tlm_speed_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_tlm_speed_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_tlm_speed_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_tlm_speed_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_tlm_speed_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_tlm_speed_backup:
        value: '((adcs_wheel_z_tlm_tlm_speed_backup_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_tlm_speed_backup_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_tlm_speed_backup_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_tlm_speed_backup_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_tlm_speed_backup_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_tlm_speed_backup_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_tlm_speed_backup_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_tlm_speed_ref:
        value: '((adcs_wheel_z_tlm_tlm_speed_ref_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_tlm_speed_ref_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_tlm_speed_ref_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_tlm_speed_ref_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_tlm_speed_ref_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_tlm_speed_ref_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_tlm_speed_ref_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_tlm_battery_current:
        value: '((adcs_wheel_z_tlm_tlm_battery_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_tlm_battery_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_tlm_battery_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_tlm_battery_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_tlm_battery_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_tlm_battery_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_tlm_battery_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_tlm_position:
        value: 'adcs_wheel_z_tlm_tlm_position_raw >= 2147483648 ? adcs_wheel_z_tlm_tlm_position_raw - 4294967296 : adcs_wheel_z_tlm_tlm_position_raw'
      adcs_wheel_z_tlm_tlm_distance_ref:
        value: 'adcs_wheel_z_tlm_tlm_distance_ref_raw >= 2147483648 ? adcs_wheel_z_tlm_tlm_distance_ref_raw - 4294967296 :
          adcs_wheel_z_tlm_tlm_distance_ref_raw'
      adcs_wheel_z_tlm_tlm_torque:
        value: '((adcs_wheel_z_tlm_tlm_torque_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_tlm_torque_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_tlm_torque_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_tlm_torque_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_tlm_torque_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_tlm_torque_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_tlm_torque_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_tlm_coil_current:
        value: '((adcs_wheel_z_tlm_tlm_coil_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_tlm_coil_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_tlm_coil_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_tlm_coil_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_tlm_coil_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_tlm_coil_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_tlm_coil_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_tlm_stator_temp:
        value: '((adcs_wheel_z_tlm_tlm_stator_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_tlm_stator_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_tlm_stator_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_tlm_stator_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_tlm_stator_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_tlm_stator_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_tlm_stator_temp_bits >> 23) & 255)))))'
  antenna_status_packet:
    seq:
      - id: antenna_uhf_state
        type: b1
enums:
  adcs_power_state:
    0: power_off
    1: power_on
    2: power_no_change
    3: power_auto
    4: power_on_pass
    5: power_off_upgrade
  adcs_reaction_wheel_error_state:
    0: data_valid
    1: encoder_no_response
    2: hall_sensor_encoder_mismatch
    3: speed_not_reached_timeout
    4: max_speed_reached
  adcs_reaction_wheel_mode:
    0: no_control
    1: duty_cycle_input
    2: speed_controller
    3: torque_controller
  agc_mode:
    0: auto
    1: manual
  at86rf215_agc_avgs_t:
    0: n_8_samples
    1: n_16_samples
    2: n_32_samples
    3: n_64_samples
  at86rf215_agc_source:
    0: filtered
    1: unfiltered
  at86rf215_agc_tgt_t:
    0: n_21_db
    1: n_24_db
    2: n_27_db
    3: n_30_db
    4: n_33_db
    5: n_36_db
    6: n_39_db
    7: n_42_db
  at86rf215_fsk_srate_t:
    0: n_50_ksps
    1: n_100_ksps
    2: n_150_ksps
    3: n_200_ksps
    4: n_300_ksps
    5: n_400_ksps
  bat_charging_state:
    0: charging
    1: discharging
  blinfo_mode:
    0: mcuboot_mode_single_slot
    1: mcuboot_mode_swap_using_scratch
    2: mcuboot_mode_upgrade_only
    3: mcuboot_mode_swap_using_move
    4: mcuboot_mode_direct_xip
    5: mcuboot_mode_direct_xip_with_revert
    6: mcuboot_mode_ram_load
    7: mcuboot_mode_firmware_loader
    8: mcuboot_mode_single_slot_ram_load
  blinfo_recovery:
    0: mcuboot_recovery_mode_none
    1: mcuboot_recovery_mode_serial_recovery
    2: mcuboot_recovery_mode_dfu
  blinfo_signature_type:
    0: mcuboot_signature_type_none
    1: mcuboot_signature_type_rsa
    2: mcuboot_signature_type_ecdsa_p256
    3: mcuboot_signature_type_ed25519
  dts_t:
    0: no_dts
    1: summer_time
    255: unknown
  filter_type:
    0: wide
    1: narrow
  fpga_boot_mode:
    0: jtag
    1: nand
    2: qspi
    3: emmc
  gnss_fix_quality:
    0: gnss_fix_quality_invalid
    1: gnss_fix_quality_gnss_sps
    2: gnss_fix_quality_dgnss
    3: gnss_fix_quality_gnss_pps
    4: gnss_fix_quality_rtk
    5: gnss_fix_quality_float_rtk
    6: gnss_fix_quality_estimated
  gnss_fix_status:
    0: gnss_fix_status_no_fix
    1: gnss_fix_status_gnss_fix
    2: gnss_fix_status_dgnss_fix
    3: gnss_fix_status_estimated_fix
  modulation:
    0: fsk
    1: n_4_fsk
    2: qpsk
  ota_status_t:
    0: ok
    1: invalid_seq
    2: invalid_session
    3: invalid_dst
    4: invalid_slot
    5: invalid_hash
    6: invalid_size
    7: invalid_state
    8: invalid_data
    9: no_sessions_left
    10: fin_operation_pending
    11: internal_error
    12: current_img_not_confirmed
  ota_subsys_t:
    0: mcu_slot_0
    1: mcu_slot_1
    2: fpga_wic
    3: mcu_littlefs
    4: fpga_littlefs
  pll_clk_src:
    0: internal
    1: external
  radio_dir:
    0: rx
    1: tx
  radio_fsm_state:
    0: disabled
    1: tx
    2: rx
    3: idle
  storage_direction:
    0: mcu
    1: fpga
  storage_file_type:
    0: file
    1: dir
  subsys_operational_state:
    0: stopped
    1: power_up
    2: operational
  time_src_t:
    0: gnss_assisted_rtc
    1: gnss_only
    2: uptime
