---
meta:
  id: phasmalamarr
  title: PHASMA-LAMARR telemetry
  endian: be
  bit-endian: be
doc: |
  PHASMA-LAMARR telemetry.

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
    APID 210: power_tlm (Power subsystem telemetry)
    APID 211: adcs_fss0_tlm (ADCS Fine Sun Sensor 0 telemetry)
    APID 212: adcs_mag0_tlm (ADCS Magnetometer 0 full telemetry)
    APID 213: adcs_gyros_tlm (ADCS Gyroscope (GYR0 + GYR1) full telemetry)
    APID 214: adcs_config_tlm (ADCS full configuration telemetry)
    APID 215: adcs_torquers_tlm (ADCS magnetorquer (torquers) full telemetry)
    APID 216: adcs_mount_config_tlm (ADCS mount (sensor/actuator alignment) configuration telemetry)
    APID 217: adcs_state_tlm (ADCS state: commanded/actual modes and estimator telemetry)
    APID 218: adcs_controller_tlm (ADCS controller telemetry: commanded/error attitude, actuator commands)
    APID 300: wod_eps_telemetry
    APID 301: wod_eps_status
    APID 302: wod_subsystems_status
    APID 303: wod_bat_status
    APID 304: wod_bat_tlm
    APID 305: wod_adcs_cubesense_tlm
    APID 306: wod_adcs_cubecomputer_tlm
    APID 307: wod_power_tlm
    APID 308: wod_adcs_state_tlm
    APID 309: wod_adcs_fss0_tlm
    APID 310: wod_adcs_mag0_tlm
    APID 311: wod_adcs_gyro0_tlm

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
  :field uhf_radio_params_tx_wait_ms: packet.payload.uhf_radio_params_tx_wait_ms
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
  :field sband_radio_params_tx_wait_ms: packet.payload.sband_radio_params_tx_wait_ms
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
  :field iidiode_out: packet.payload.eps_telemetry_p_iidiode_out
  :field vidiode_out: packet.payload.eps_telemetry_p_vidiode_out
  :field i3v3_drw: packet.payload.eps_telemetry_p_i3v3_drw
  :field i5v_drw: packet.payload.eps_telemetry_p_i5v_drw
  :field ipcm12v: packet.payload.eps_telemetry_p_ipcm12v
  :field vpcm12v: packet.payload.eps_telemetry_p_vpcm12v
  :field ipcmbatv: packet.payload.eps_telemetry_p_ipcmbatv
  :field vpcmbatv: packet.payload.eps_telemetry_p_vpcmbatv
  :field ipcm5v: packet.payload.eps_telemetry_p_ipcm5v
  :field vpcm5v: packet.payload.eps_telemetry_p_vpcm5v
  :field ipcm3v3: packet.payload.eps_telemetry_p_ipcm3v3
  :field vpcm3v3: packet.payload.eps_telemetry_p_vpcm3v3
  :field vsw4: packet.payload.eps_telemetry_p_vsw4
  :field isw4: packet.payload.eps_telemetry_p_isw4
  :field vsw5: packet.payload.eps_telemetry_p_vsw5
  :field isw5: packet.payload.eps_telemetry_p_isw5
  :field vsw6: packet.payload.eps_telemetry_p_vsw6
  :field isw6: packet.payload.eps_telemetry_p_isw6
  :field vsw7: packet.payload.eps_telemetry_p_vsw7
  :field isw7: packet.payload.eps_telemetry_p_isw7
  :field vsw8: packet.payload.eps_telemetry_p_vsw8
  :field isw8: packet.payload.eps_telemetry_p_isw8
  :field vsw9: packet.payload.eps_telemetry_p_vsw9
  :field isw9: packet.payload.eps_telemetry_p_isw9
  :field vsw10: packet.payload.eps_telemetry_p_vsw10
  :field isw10: packet.payload.eps_telemetry_p_isw10
  :field tbrd: packet.payload.eps_telemetry_p_tbrd
  :field vbcr1: packet.payload.eps_telemetry_p_vbcr1
  :field ibcr1a: packet.payload.eps_telemetry_p_ibcr1a
  :field ibcr1b: packet.payload.eps_telemetry_p_ibcr1b
  :field tbcr1a: packet.payload.eps_telemetry_p_tbcr1a
  :field tbcr1b: packet.payload.eps_telemetry_p_tbcr1b
  :field vbcr2: packet.payload.eps_telemetry_p_vbcr2
  :field ibcr2a: packet.payload.eps_telemetry_p_ibcr2a
  :field ibcr2b: packet.payload.eps_telemetry_p_ibcr2b
  :field tbcr2a: packet.payload.eps_telemetry_p_tbcr2a
  :field tbcr2b: packet.payload.eps_telemetry_p_tbcr2b
  :field vbcr3: packet.payload.eps_telemetry_p_vbcr3
  :field ibcr3a: packet.payload.eps_telemetry_p_ibcr3a
  :field ibcr3b: packet.payload.eps_telemetry_p_ibcr3b
  :field tbcr3a: packet.payload.eps_telemetry_p_tbcr3a
  :field tbcr3b: packet.payload.eps_telemetry_p_tbcr3b
  :field vbcr4: packet.payload.eps_telemetry_p_vbcr4
  :field ibcr4a: packet.payload.eps_telemetry_p_ibcr4a
  :field ibcr4b: packet.payload.eps_telemetry_p_ibcr4b
  :field tbcr4a: packet.payload.eps_telemetry_p_tbcr4a
  :field tbcr4b: packet.payload.eps_telemetry_p_tbcr4b
  :field vbcr5: packet.payload.eps_telemetry_p_vbcr5
  :field ibcr5a: packet.payload.eps_telemetry_p_ibcr5a
  :field ibcr5b: packet.payload.eps_telemetry_p_ibcr5b
  :field tbcr5a: packet.payload.eps_telemetry_p_tbcr5a
  :field tbcr5b: packet.payload.eps_telemetry_p_tbcr5b
  :field vbcr6: packet.payload.eps_telemetry_p_vbcr6
  :field ibcr6a: packet.payload.eps_telemetry_p_ibcr6a
  :field ibcr6b: packet.payload.eps_telemetry_p_ibcr6b
  :field tbcr6a: packet.payload.eps_telemetry_p_tbcr6a
  :field tbcr6b: packet.payload.eps_telemetry_p_tbcr6b
  :field vbcr7: packet.payload.eps_telemetry_p_vbcr7
  :field ibcr7a: packet.payload.eps_telemetry_p_ibcr7a
  :field ibcr7b: packet.payload.eps_telemetry_p_ibcr7b
  :field tbcr7a: packet.payload.eps_telemetry_p_tbcr7a
  :field tbcr7b: packet.payload.eps_telemetry_p_tbcr7b
  :field vbcr8: packet.payload.eps_telemetry_p_vbcr8
  :field ibcr8a: packet.payload.eps_telemetry_p_ibcr8a
  :field ibcr8b: packet.payload.eps_telemetry_p_ibcr8b
  :field tbcr8a: packet.payload.eps_telemetry_p_tbcr8a
  :field tbcr8b: packet.payload.eps_telemetry_p_tbcr8b
  :field vbcr9: packet.payload.eps_telemetry_p_vbcr9
  :field ibcr9a: packet.payload.eps_telemetry_p_ibcr9a
  :field ibcr9b: packet.payload.eps_telemetry_p_ibcr9b
  :field tbcr9a: packet.payload.eps_telemetry_p_tbcr9a
  :field tbcr9b: packet.payload.eps_telemetry_p_tbcr9b
  :field tlm_tbrd_db: packet.payload.eps_telemetry_p_tlm_tbrd_db
  :field eps_board_status: packet.payload.eps_status_p_eps_board_status
  :field eps_last_error: packet.payload.eps_status_p_eps_last_error
  :field eps_version: packet.payload.eps_status_p_eps_version
  :field eps_checksum: packet.payload.eps_status_p_eps_checksum
  :field eps_revision: packet.payload.eps_status_p_eps_revision
  :field eps_communications_watchdog_period: packet.payload.eps_status_p_eps_communications_watchdog_period
  :field eps_number_of_brownout_resets: packet.payload.eps_status_p_eps_number_of_brownout_resets
  :field eps_number_of_auto_software_resets: packet.payload.eps_status_p_eps_number_of_auto_software_resets
  :field eps_number_of_manual_resets: packet.payload.eps_status_p_eps_number_of_manual_resets
  :field eps_number_of_comms_wdt_resets: packet.payload.eps_status_p_eps_number_of_comms_wdt_resets
  :field eps_actual_state_of_all_pdms: packet.payload.eps_status_p_eps_actual_state_of_all_pdms
  :field eps_expected_state_of_all_pdms: packet.payload.eps_status_p_eps_expected_state_of_all_pdms
  :field eps_initial_state_of_all_pdms: packet.payload.eps_status_p_eps_initial_state_of_all_pdms
  :field eps_pdm_4_actual_status: packet.payload.eps_status_p_eps_pdm_4_actual_status
  :field eps_pdm_4_timer_limit: packet.payload.eps_status_p_eps_pdm_4_timer_limit
  :field eps_pdm_4_current_timer_value: packet.payload.eps_status_p_eps_pdm_4_current_timer_value
  :field eps_pdm_5_actual_status: packet.payload.eps_status_p_eps_pdm_5_actual_status
  :field eps_pdm_5_timer_limit: packet.payload.eps_status_p_eps_pdm_5_timer_limit
  :field eps_pdm_5_current_timer_value: packet.payload.eps_status_p_eps_pdm_5_current_timer_value
  :field eps_pdm_6_actual_status: packet.payload.eps_status_p_eps_pdm_6_actual_status
  :field eps_pdm_6_timer_limit: packet.payload.eps_status_p_eps_pdm_6_timer_limit
  :field eps_pdm_6_current_timer_value: packet.payload.eps_status_p_eps_pdm_6_current_timer_value
  :field eps_pdm_7_actual_status: packet.payload.eps_status_p_eps_pdm_7_actual_status
  :field eps_pdm_7_timer_limit: packet.payload.eps_status_p_eps_pdm_7_timer_limit
  :field eps_pdm_7_current_timer_value: packet.payload.eps_status_p_eps_pdm_7_current_timer_value
  :field eps_pdm_8_actual_status: packet.payload.eps_status_p_eps_pdm_8_actual_status
  :field eps_pdm_8_timer_limit: packet.payload.eps_status_p_eps_pdm_8_timer_limit
  :field eps_pdm_8_current_timer_value: packet.payload.eps_status_p_eps_pdm_8_current_timer_value
  :field eps_pdm_9_actual_status: packet.payload.eps_status_p_eps_pdm_9_actual_status
  :field eps_pdm_9_timer_limit: packet.payload.eps_status_p_eps_pdm_9_timer_limit
  :field eps_pdm_9_current_timer_value: packet.payload.eps_status_p_eps_pdm_9_current_timer_value
  :field eps_pdm_10_actual_status: packet.payload.eps_status_p_eps_pdm_10_actual_status
  :field eps_pdm_10_timer_limit: packet.payload.eps_status_p_eps_pdm_10_timer_limit
  :field eps_pdm_10_current_timer_value: packet.payload.eps_status_p_eps_pdm_10_current_timer_value
  :field eps_state: packet.payload.subsys_status_p_eps_state
  :field eps_error_code: packet.payload.subsys_status_p_eps_error_code
  :field adcs_state: packet.payload.subsys_status_p_adcs_state
  :field adcs_error_code: packet.payload.subsys_status_p_adcs_error_code
  :field gnss_state: packet.payload.subsys_status_p_gnss_state
  :field gnss_error_code: packet.payload.subsys_status_p_gnss_error_code
  :field clk_tree_state: packet.payload.subsys_status_p_clk_tree_state
  :field clk_tree_error_code: packet.payload.subsys_status_p_clk_tree_error_code
  :field gnss_eth_state: packet.payload.subsys_status_p_gnss_eth_state
  :field gnss_eth_error_code: packet.payload.subsys_status_p_gnss_eth_error_code
  :field payload_state: packet.payload.subsys_status_p_payload_state
  :field payload_error_code: packet.payload.subsys_status_p_payload_error_code
  :field bat_board_status: packet.payload.bat_status_p_bat_board_status
  :field bat_last_error: packet.payload.bat_status_p_bat_last_error
  :field bat_version: packet.payload.bat_status_p_bat_version
  :field bat_checksum: packet.payload.bat_status_p_bat_checksum
  :field bat_number_of_brownout_resets: packet.payload.bat_status_p_bat_number_of_brownout_resets
  :field bat_number_of_auto_software_resets: packet.payload.bat_status_p_bat_number_of_auto_software_resets
  :field bat_number_of_manual_resets: packet.payload.bat_status_p_bat_number_of_manual_resets
  :field bat_heater_controller_status: packet.payload.bat_status_p_bat_heater_controller_status
  :field bat_vbat: packet.payload.bat_tlm_p_bat_vbat
  :field bat_ibat: packet.payload.bat_tlm_p_bat_ibat
  :field bat_idirbat: packet.payload.bat_tlm_p_bat_idirbat
  :field bat_tbrd: packet.payload.bat_tlm_p_bat_tbrd
  :field bat_ipcm5v: packet.payload.bat_tlm_p_bat_ipcm5v
  :field bat_vpcm5v: packet.payload.bat_tlm_p_bat_vpcm5v
  :field bat_ipcm3v3: packet.payload.bat_tlm_p_bat_ipcm3v3
  :field bat_vpcm3v3: packet.payload.bat_tlm_p_bat_vpcm3v3
  :field bat_tbat1: packet.payload.bat_tlm_p_bat_tbat1
  :field bat_hbat1: packet.payload.bat_tlm_p_bat_hbat1
  :field bat_tbat2: packet.payload.bat_tlm_p_bat_tbat2
  :field bat_hbat2: packet.payload.bat_tlm_p_bat_hbat2
  :field bat_tbat3: packet.payload.bat_tlm_p_bat_tbat3
  :field bat_hbat3: packet.payload.bat_tlm_p_bat_hbat3
  :field bat_tbat4: packet.payload.bat_tlm_p_bat_tbat4
  :field bat_hbat4: packet.payload.bat_tlm_p_bat_hbat4
  :field mcu_current: packet.payload.adcs_cubesense_tlm_p_mcu_current
  :field mcu_voltage: packet.payload.adcs_cubesense_tlm_p_mcu_voltage
  :field mcu_temperature: packet.payload.adcs_cubesense_tlm_p_mcu_temperature
  :field cam_current: packet.payload.adcs_cubesense_tlm_p_cam_current
  :field sram_current: packet.payload.adcs_cubesense_tlm_p_sram_current
  :field cam_max_current: packet.payload.adcs_cubesense_tlm_p_cam_max_current
  :field sram_max_current: packet.payload.adcs_cubesense_tlm_p_sram_max_current
  :field cam_overcurrent: packet.payload.adcs_cubesense_tlm_p_cam_overcurrent
  :field sram_overcurrent: packet.payload.adcs_cubesense_tlm_p_sram_overcurrent
  :field cam_light_threshold: packet.payload.adcs_cubesense_tlm_p_cam_light_threshold
  :field cam_auto_adjust: packet.payload.adcs_cubesense_tlm_p_cam_auto_adjust
  :field cam_exposure: packet.payload.adcs_cubesense_tlm_p_cam_exposure
  :field cam_agc: packet.payload.adcs_cubesense_tlm_p_cam_agc
  :field cam_blue_gain: packet.payload.adcs_cubesense_tlm_p_cam_blue_gain
  :field cam_red_gain: packet.payload.adcs_cubesense_tlm_p_cam_red_gain
  :field selected_nodes_wheels: packet.payload.adcs_cubecomputer_tlm_p_selected_nodes_wheels
  :field selected_nodes_mag: packet.payload.adcs_cubecomputer_tlm_p_selected_nodes_mag
  :field selected_nodes_fss: packet.payload.adcs_cubecomputer_tlm_p_selected_nodes_fss
  :field selected_nodes_gyro: packet.payload.adcs_cubecomputer_tlm_p_selected_nodes_gyro
  :field selected_nodes_gnss: packet.payload.adcs_cubecomputer_tlm_p_selected_nodes_gnss
  :field adcs_pwr_rwl0: packet.payload.adcs_cubecomputer_tlm_p_adcs_pwr_rwl0
  :field adcs_pwr_rwl1: packet.payload.adcs_cubecomputer_tlm_p_adcs_pwr_rwl1
  :field adcs_pwr_rwl2: packet.payload.adcs_cubecomputer_tlm_p_adcs_pwr_rwl2
  :field adcs_pwr_mag0: packet.payload.adcs_cubecomputer_tlm_p_adcs_pwr_mag0
  :field adcs_pwr_gyro0: packet.payload.adcs_cubecomputer_tlm_p_adcs_pwr_gyro0
  :field adcs_pwr_gyro1: packet.payload.adcs_cubecomputer_tlm_p_adcs_pwr_gyro1
  :field adcs_pwr_fss0: packet.payload.adcs_cubecomputer_tlm_p_adcs_pwr_fss0
  :field port_diagnostics_global_error_code: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_global_error_code
  :field port_diagnostics_none_expected: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_none_expected
  :field port_diagnostics_none_discovered_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_none_discovered_error
  :field port_diagnostics_expected_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_expected_match_error
  :field port_diagnostics_addr_assign_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_addr_assign_error
  :field port_diagnostics_abstract_type_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_abstract_type_error
  :field port_diagnostics_config_persist_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_config_persist_error
  :field port_diagnostics_sensor4_error_code: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_error_code
  :field port_diagnostics_sensor4_unexpected_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_unexpected_error
  :field port_diagnostics_sensor4_comms_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_comms_error
  :field port_diagnostics_sensor4_node_type_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_node_type_match_error
  :field port_diagnostics_sensor4_serial_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_serial_match_error
  :field port_diagnostics_sensor4_addr_assign_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_addr_assign_error
  :field port_diagnostics_sensor4_abstract_type_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_abstract_type_error
  :field port_diagnostics_sensor4_serial_resolve_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_serial_resolve_error
  :field port_diagnostics_sensor8_error_code: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_error_code
  :field port_diagnostics_sensor8_unexpected_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_unexpected_error
  :field port_diagnostics_sensor8_comms_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_comms_error
  :field port_diagnostics_sensor8_node_type_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_node_type_match_error
  :field port_diagnostics_sensor8_serial_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_serial_match_error
  :field port_diagnostics_sensor8_addr_assign_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_addr_assign_error
  :field port_diagnostics_sensor8_abstract_type_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_abstract_type_error
  :field port_diagnostics_sensor8_serial_resolve_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_serial_resolve_error
  :field port_diagnostics_wheel1_error_code: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_error_code
  :field port_diagnostics_wheel1_unexpected_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_unexpected_error
  :field port_diagnostics_wheel1_comms_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_comms_error
  :field port_diagnostics_wheel1_node_type_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_node_type_match_error
  :field port_diagnostics_wheel1_serial_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_serial_match_error
  :field port_diagnostics_wheel1_addr_assign_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_addr_assign_error
  :field port_diagnostics_wheel1_abstract_type_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_abstract_type_error
  :field port_diagnostics_wheel1_serial_resolve_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_serial_resolve_error
  :field port_diagnostics_wheel2_error_code: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_error_code
  :field port_diagnostics_wheel2_unexpected_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_unexpected_error
  :field port_diagnostics_wheel2_comms_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_comms_error
  :field port_diagnostics_wheel2_node_type_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_node_type_match_error
  :field port_diagnostics_wheel2_serial_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_serial_match_error
  :field port_diagnostics_wheel2_addr_assign_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_addr_assign_error
  :field port_diagnostics_wheel2_abstract_type_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_abstract_type_error
  :field port_diagnostics_wheel2_serial_resolve_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_serial_resolve_error
  :field port_diagnostics_wheel3_error_code: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_error_code
  :field port_diagnostics_wheel3_unexpected_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_unexpected_error
  :field port_diagnostics_wheel3_comms_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_comms_error
  :field port_diagnostics_wheel3_node_type_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_node_type_match_error
  :field port_diagnostics_wheel3_serial_match_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_serial_match_error
  :field port_diagnostics_wheel3_addr_assign_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_addr_assign_error
  :field port_diagnostics_wheel3_abstract_type_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_abstract_type_error
  :field port_diagnostics_wheel3_serial_resolve_error: packet.payload.adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_serial_resolve_error
  :field mag_mcu_temp: packet.payload.adcs_cubecomputer_tlm_p_mag_mcu_temp
  :field mag_mcu_current: packet.payload.adcs_cubecomputer_tlm_p_mag_mcu_current
  :field mag_mcu_voltage: packet.payload.adcs_cubecomputer_tlm_p_mag_mcu_voltage
  :field mag_primary_temp: packet.payload.adcs_cubecomputer_tlm_p_mag_primary_temp
  :field mag_red_temp: packet.payload.adcs_cubecomputer_tlm_p_mag_red_temp
  :field gnss_uart_bytes_recv: packet.payload.adcs_cubecomputer_tlm_p_gnss_uart_bytes_recv
  :field gnss_uart_error_flags: packet.payload.adcs_cubecomputer_tlm_p_gnss_uart_error_flags
  :field gnss_secs: packet.payload.adcs_cubecomputer_tlm_p_gnss_secs
  :field gnss_nsecs: packet.payload.adcs_cubecomputer_tlm_p_gnss_nsecs
  :field gnss_pos_ecef_x: packet.payload.adcs_cubecomputer_tlm_p_gnss_pos_ecef_x
  :field gnss_pos_ecef_y: packet.payload.adcs_cubecomputer_tlm_p_gnss_pos_ecef_y
  :field gnss_pos_ecef_z: packet.payload.adcs_cubecomputer_tlm_p_gnss_pos_ecef_z
  :field gnss_vel_ecef_x: packet.payload.adcs_cubecomputer_tlm_p_gnss_vel_ecef_x
  :field gnss_vel_ecef_y: packet.payload.adcs_cubecomputer_tlm_p_gnss_vel_ecef_y
  :field gnss_vel_ecef_z: packet.payload.adcs_cubecomputer_tlm_p_gnss_vel_ecef_z
  :field gnss_gnss_secs: packet.payload.adcs_cubecomputer_tlm_p_gnss_gnss_secs
  :field gnss_gnss_nsecs: packet.payload.adcs_cubecomputer_tlm_p_gnss_gnss_nsecs
  :field gnss_valid: packet.payload.adcs_cubecomputer_tlm_p_gnss_valid
  :field antenna_tcc_uhf_gpio_deploy_period_secs: packet.payload.telemetry_mission_settings_antenna_tcc_uhf_gpio_deploy_period_secs
  :field antenna_tcc_uhf_eps_deploy_period_secs: packet.payload.telemetry_mission_settings_antenna_tcc_uhf_eps_deploy_period_secs
  :field antenna_payload_uhf_eps_deploy_period_secs: packet.payload.telemetry_mission_settings_antenna_payload_uhf_eps_deploy_period_secs
  :field solar_panels_deploy_period_secs: packet.payload.telemetry_mission_settings_solar_panels_deploy_period_secs
  :field uhf_tlm_period_secs: packet.payload.telemetry_mission_settings_uhf_tlm_period_secs
  :field sband_tlm_period_secs: packet.payload.telemetry_mission_settings_sband_tlm_period_secs
  :field satellite_commissioned: packet.payload.telemetry_mission_settings_satellite_commissioned
  :field power_critical_entry_voltage_v: packet.payload.telemetry_mission_settings_power_critical_entry_voltage_v
  :field power_critical_exit_voltage_v: packet.payload.telemetry_mission_settings_power_critical_exit_voltage_v
  :field power_low_entry_voltage_v: packet.payload.telemetry_mission_settings_power_low_entry_voltage_v
  :field power_low_exit_voltage_v: packet.payload.telemetry_mission_settings_power_low_exit_voltage_v
  :field power_nominal_entry_voltage_v: packet.payload.telemetry_mission_settings_power_nominal_entry_voltage_v
  :field power_nominal_exit_voltage_v: packet.payload.telemetry_mission_settings_power_nominal_exit_voltage_v
  :field power_critical_gnss_policy: packet.payload.telemetry_mission_settings_power_critical_gnss_policy
  :field power_critical_gnss_eth_policy: packet.payload.telemetry_mission_settings_power_critical_gnss_eth_policy
  :field power_critical_gnss_clk_policy: packet.payload.telemetry_mission_settings_power_critical_gnss_clk_policy
  :field power_critical_adcs_policy: packet.payload.telemetry_mission_settings_power_critical_adcs_policy
  :field power_critical_payload_policy: packet.payload.telemetry_mission_settings_power_critical_payload_policy
  :field power_low_gnss_policy: packet.payload.telemetry_mission_settings_power_low_gnss_policy
  :field power_low_gnss_eth_policy: packet.payload.telemetry_mission_settings_power_low_gnss_eth_policy
  :field power_low_gnss_clk_policy: packet.payload.telemetry_mission_settings_power_low_gnss_clk_policy
  :field power_low_adcs_policy: packet.payload.telemetry_mission_settings_power_low_adcs_policy
  :field power_low_payload_policy: packet.payload.telemetry_mission_settings_power_low_payload_policy
  :field power_nominal_gnss_policy: packet.payload.telemetry_mission_settings_power_nominal_gnss_policy
  :field power_nominal_gnss_eth_policy: packet.payload.telemetry_mission_settings_power_nominal_gnss_eth_policy
  :field power_nominal_gnss_clk_policy: packet.payload.telemetry_mission_settings_power_nominal_gnss_clk_policy
  :field power_nominal_adcs_policy: packet.payload.telemetry_mission_settings_power_nominal_adcs_policy
  :field power_nominal_payload_policy: packet.payload.telemetry_mission_settings_power_nominal_payload_policy
  :field power_high_gnss_policy: packet.payload.telemetry_mission_settings_power_high_gnss_policy
  :field power_high_gnss_eth_policy: packet.payload.telemetry_mission_settings_power_high_gnss_eth_policy
  :field power_high_gnss_clk_policy: packet.payload.telemetry_mission_settings_power_high_gnss_clk_policy
  :field power_high_adcs_policy: packet.payload.telemetry_mission_settings_power_high_adcs_policy
  :field power_high_payload_policy: packet.payload.telemetry_mission_settings_power_high_payload_policy
  :field adcs_tlm_period_secs: packet.payload.telemetry_mission_settings_adcs_tlm_period_secs
  :field adcs_op_mode: packet.payload.telemetry_mission_settings_adcs_op_mode
  :field adcs_manual_ctrl_mode: packet.payload.telemetry_mission_settings_adcs_manual_ctrl_mode
  :field adcs_auto_ctrl_mode: packet.payload.telemetry_mission_settings_adcs_auto_ctrl_mode
  :field adcs_commissioning_fss0_commissioned: packet.payload.telemetry_mission_settings_adcs_commissioning_fss0_commissioned
  :field adcs_commissioning_css_commissioned: packet.payload.telemetry_mission_settings_adcs_commissioning_css_commissioned
  :field adcs_commissioning_gnss_commissioned: packet.payload.telemetry_mission_settings_adcs_commissioning_gnss_commissioned
  :field adcs_commissioning_mag0_calibrated: packet.payload.telemetry_mission_settings_adcs_commissioning_mag0_calibrated
  :field adcs_commissioning_wheels_mounting_verified: packet.payload.telemetry_mission_settings_adcs_commissioning_wheels_mounting_verified
  :field adcs_commissioning_y_wheel_verified: packet.payload.telemetry_mission_settings_adcs_commissioning_y_wheel_verified
  :field adcs_commissioning_torquers_mounting_verified: packet.payload.telemetry_mission_settings_adcs_commissioning_torquers_mounting_verified
  :field adcs_commissioning_ekf_commissioned: packet.payload.telemetry_mission_settings_adcs_commissioning_ekf_commissioned
  :field adcs_rwl_cal_tlm_secs: packet.payload.adcs_rwl_cal_tlm_secs
  :field adcs_rwl_cal_tlm_nsecs: packet.payload.adcs_rwl_cal_tlm_nsecs
  :field adcs_rwl_cal_tlm_torque_vec_x: packet.payload.adcs_rwl_cal_tlm_torque_vec_x
  :field adcs_rwl_cal_tlm_torque_vec_y: packet.payload.adcs_rwl_cal_tlm_torque_vec_y
  :field adcs_rwl_cal_tlm_torque_vec_z: packet.payload.adcs_rwl_cal_tlm_torque_vec_z
  :field adcs_rwl_cal_tlm_mom_vec_x: packet.payload.adcs_rwl_cal_tlm_mom_vec_x
  :field adcs_rwl_cal_tlm_mom_vec_y: packet.payload.adcs_rwl_cal_tlm_mom_vec_y
  :field adcs_rwl_cal_tlm_mom_vec_z: packet.payload.adcs_rwl_cal_tlm_mom_vec_z
  :field adcs_rwl_cal_tlm_is_valid: packet.payload.adcs_rwl_cal_tlm_is_valid
  :field adcs_wheel_x_tlm_p_health_mcu_temp: packet.payload.adcs_wheel_x_tlm_p_health_mcu_temp
  :field adcs_wheel_x_tlm_p_health_mcu_current: packet.payload.adcs_wheel_x_tlm_p_health_mcu_current
  :field adcs_wheel_x_tlm_p_health_bat_voltage: packet.payload.adcs_wheel_x_tlm_p_health_bat_voltage
  :field adcs_wheel_x_tlm_p_health_bat_current: packet.payload.adcs_wheel_x_tlm_p_health_bat_current
  :field adcs_wheel_x_tlm_p_tlm_speed: packet.payload.adcs_wheel_x_tlm_p_tlm_speed
  :field adcs_wheel_x_tlm_p_tlm_speed_backup: packet.payload.adcs_wheel_x_tlm_p_tlm_speed_backup
  :field adcs_wheel_x_tlm_p_tlm_speed_ref: packet.payload.adcs_wheel_x_tlm_p_tlm_speed_ref
  :field adcs_wheel_x_tlm_p_tlm_battery_current: packet.payload.adcs_wheel_x_tlm_p_tlm_battery_current
  :field adcs_wheel_x_tlm_p_tlm_position: packet.payload.adcs_wheel_x_tlm_p_tlm_position
  :field adcs_wheel_x_tlm_p_tlm_distance_ref: packet.payload.adcs_wheel_x_tlm_p_tlm_distance_ref
  :field adcs_wheel_x_tlm_p_tlm_torque: packet.payload.adcs_wheel_x_tlm_p_tlm_torque
  :field adcs_wheel_x_tlm_p_tlm_coil_current: packet.payload.adcs_wheel_x_tlm_p_tlm_coil_current
  :field adcs_wheel_x_tlm_p_tlm_stator_temp: packet.payload.adcs_wheel_x_tlm_p_tlm_stator_temp
  :field adcs_wheel_x_tlm_p_tlm_ctrl_mode: packet.payload.adcs_wheel_x_tlm_p_tlm_ctrl_mode
  :field adcs_wheel_x_tlm_p_tlm_data_error_state: packet.payload.adcs_wheel_x_tlm_p_tlm_data_error_state
  :field adcs_wheel_x_tlm_p_tlm_pos_error_state: packet.payload.adcs_wheel_x_tlm_p_tlm_pos_error_state
  :field adcs_wheel_x_tlm_p_tlm_torque_error_state: packet.payload.adcs_wheel_x_tlm_p_tlm_torque_error_state
  :field adcs_wheel_y_tlm_p_health_mcu_temp: packet.payload.adcs_wheel_y_tlm_p_health_mcu_temp
  :field adcs_wheel_y_tlm_p_health_mcu_current: packet.payload.adcs_wheel_y_tlm_p_health_mcu_current
  :field adcs_wheel_y_tlm_p_health_bat_voltage: packet.payload.adcs_wheel_y_tlm_p_health_bat_voltage
  :field adcs_wheel_y_tlm_p_health_bat_current: packet.payload.adcs_wheel_y_tlm_p_health_bat_current
  :field adcs_wheel_y_tlm_p_tlm_speed: packet.payload.adcs_wheel_y_tlm_p_tlm_speed
  :field adcs_wheel_y_tlm_p_tlm_speed_backup: packet.payload.adcs_wheel_y_tlm_p_tlm_speed_backup
  :field adcs_wheel_y_tlm_p_tlm_speed_ref: packet.payload.adcs_wheel_y_tlm_p_tlm_speed_ref
  :field adcs_wheel_y_tlm_p_tlm_battery_current: packet.payload.adcs_wheel_y_tlm_p_tlm_battery_current
  :field adcs_wheel_y_tlm_p_tlm_position: packet.payload.adcs_wheel_y_tlm_p_tlm_position
  :field adcs_wheel_y_tlm_p_tlm_distance_ref: packet.payload.adcs_wheel_y_tlm_p_tlm_distance_ref
  :field adcs_wheel_y_tlm_p_tlm_torque: packet.payload.adcs_wheel_y_tlm_p_tlm_torque
  :field adcs_wheel_y_tlm_p_tlm_coil_current: packet.payload.adcs_wheel_y_tlm_p_tlm_coil_current
  :field adcs_wheel_y_tlm_p_tlm_stator_temp: packet.payload.adcs_wheel_y_tlm_p_tlm_stator_temp
  :field adcs_wheel_y_tlm_p_tlm_ctrl_mode: packet.payload.adcs_wheel_y_tlm_p_tlm_ctrl_mode
  :field adcs_wheel_y_tlm_p_tlm_data_error_state: packet.payload.adcs_wheel_y_tlm_p_tlm_data_error_state
  :field adcs_wheel_y_tlm_p_tlm_pos_error_state: packet.payload.adcs_wheel_y_tlm_p_tlm_pos_error_state
  :field adcs_wheel_y_tlm_p_tlm_torque_error_state: packet.payload.adcs_wheel_y_tlm_p_tlm_torque_error_state
  :field adcs_wheel_z_tlm_p_health_mcu_temp: packet.payload.adcs_wheel_z_tlm_p_health_mcu_temp
  :field adcs_wheel_z_tlm_p_health_mcu_current: packet.payload.adcs_wheel_z_tlm_p_health_mcu_current
  :field adcs_wheel_z_tlm_p_health_bat_voltage: packet.payload.adcs_wheel_z_tlm_p_health_bat_voltage
  :field adcs_wheel_z_tlm_p_health_bat_current: packet.payload.adcs_wheel_z_tlm_p_health_bat_current
  :field adcs_wheel_z_tlm_p_tlm_speed: packet.payload.adcs_wheel_z_tlm_p_tlm_speed
  :field adcs_wheel_z_tlm_p_tlm_speed_backup: packet.payload.adcs_wheel_z_tlm_p_tlm_speed_backup
  :field adcs_wheel_z_tlm_p_tlm_speed_ref: packet.payload.adcs_wheel_z_tlm_p_tlm_speed_ref
  :field adcs_wheel_z_tlm_p_tlm_battery_current: packet.payload.adcs_wheel_z_tlm_p_tlm_battery_current
  :field adcs_wheel_z_tlm_p_tlm_position: packet.payload.adcs_wheel_z_tlm_p_tlm_position
  :field adcs_wheel_z_tlm_p_tlm_distance_ref: packet.payload.adcs_wheel_z_tlm_p_tlm_distance_ref
  :field adcs_wheel_z_tlm_p_tlm_torque: packet.payload.adcs_wheel_z_tlm_p_tlm_torque
  :field adcs_wheel_z_tlm_p_tlm_coil_current: packet.payload.adcs_wheel_z_tlm_p_tlm_coil_current
  :field adcs_wheel_z_tlm_p_tlm_stator_temp: packet.payload.adcs_wheel_z_tlm_p_tlm_stator_temp
  :field adcs_wheel_z_tlm_p_tlm_ctrl_mode: packet.payload.adcs_wheel_z_tlm_p_tlm_ctrl_mode
  :field adcs_wheel_z_tlm_p_tlm_data_error_state: packet.payload.adcs_wheel_z_tlm_p_tlm_data_error_state
  :field adcs_wheel_z_tlm_p_tlm_pos_error_state: packet.payload.adcs_wheel_z_tlm_p_tlm_pos_error_state
  :field adcs_wheel_z_tlm_p_tlm_torque_error_state: packet.payload.adcs_wheel_z_tlm_p_tlm_torque_error_state
  :field antenna_uhf_state: packet.payload.antenna_uhf_state
  :field power_tlm_status: packet.payload.power_tlm_status
  :field charging: packet.payload.power_tlm_charging
  :field vbat: packet.payload.power_tlm_vbat
  :field power_tlm_vpcm3v3: packet.payload.power_tlm_vpcm3v3
  :field power_tlm_ipcm3v3: packet.payload.power_tlm_ipcm3v3
  :field power_tlm_vpcm5v: packet.payload.power_tlm_vpcm5v
  :field power_tlm_ipcm5v: packet.payload.power_tlm_ipcm5v
  :field power_tlm_vpcm12v: packet.payload.power_tlm_vpcm12v
  :field power_tlm_ipcm12v: packet.payload.power_tlm_ipcm12v
  :field power_tlm_vbcr7: packet.payload.power_tlm_vbcr7
  :field ibcr7: packet.payload.power_tlm_ibcr7
  :field power_tlm_vbcr6: packet.payload.power_tlm_vbcr6
  :field ibcr6: packet.payload.power_tlm_ibcr6
  :field power_tlm_vbcr1: packet.payload.power_tlm_vbcr1
  :field ibcr1: packet.payload.power_tlm_ibcr1
  :field power_tlm_vbcr4: packet.payload.power_tlm_vbcr4
  :field ibcr4: packet.payload.power_tlm_ibcr4
  :field power_tlm_vbcr5: packet.payload.power_tlm_vbcr5
  :field ibcr5: packet.payload.power_tlm_ibcr5
  :field power_tlm_vbcr3: packet.payload.power_tlm_vbcr3
  :field ibcr3: packet.payload.power_tlm_ibcr3
  :field power_tlm_vbcr2: packet.payload.power_tlm_vbcr2
  :field ibcr2: packet.payload.power_tlm_ibcr2
  :field v_obc: packet.payload.power_tlm_v_obc
  :field i_obc: packet.payload.power_tlm_i_obc
  :field v_gnss: packet.payload.power_tlm_v_gnss
  :field i_gnss: packet.payload.power_tlm_i_gnss
  :field v_gnss_eth: packet.payload.power_tlm_v_gnss_eth
  :field i_gnss_eth: packet.payload.power_tlm_i_gnss_eth
  :field v_gnss_clk: packet.payload.power_tlm_v_gnss_clk
  :field i_gnss_clk: packet.payload.power_tlm_i_gnss_clk
  :field v_adcs: packet.payload.power_tlm_v_adcs
  :field i_adcs: packet.payload.power_tlm_i_adcs
  :field v_payload: packet.payload.power_tlm_v_payload
  :field i_payload: packet.payload.power_tlm_i_payload
  :field v_tcc_ant_dep: packet.payload.power_tlm_v_tcc_ant_dep
  :field i_tcc_ant_dep: packet.payload.power_tlm_i_tcc_ant_dep
  :field v_payload_ant_dep: packet.payload.power_tlm_v_payload_ant_dep
  :field i_payload_ant_dep: packet.payload.power_tlm_i_payload_ant_dep
  :field secs: packet.payload.adcs_fss0_tlm_secs
  :field nsecs: packet.payload.adcs_fss0_tlm_nsecs
  :field alpha: packet.payload.adcs_fss0_tlm_alpha
  :field beta: packet.payload.adcs_fss0_tlm_beta
  :field capture_result: packet.payload.adcs_fss0_tlm_capture_result
  :field detection_result: packet.payload.adcs_fss0_tlm_detection_result
  :field is_valid: packet.payload.adcs_fss0_tlm_is_valid
  :field cal_vec_x: packet.payload.adcs_fss0_tlm_cal_vec_x
  :field cal_vec_y: packet.payload.adcs_fss0_tlm_cal_vec_y
  :field cal_vec_z: packet.payload.adcs_fss0_tlm_cal_vec_z
  :field is_best: packet.payload.adcs_fss0_tlm_is_best
  :field mcu_temp: packet.payload.adcs_fss0_tlm_mcu_temp
  :field adcs_fss0_tlm_mcu_current: packet.payload.adcs_fss0_tlm_mcu_current
  :field adcs_fss0_tlm_mcu_voltage: packet.payload.adcs_fss0_tlm_mcu_voltage
  :field adcs_fss0_tlm_cam_current: packet.payload.adcs_fss0_tlm_cam_current
  :field adcs_fss0_tlm_sram_current: packet.payload.adcs_fss0_tlm_sram_current
  :field overcurrent_cam: packet.payload.adcs_fss0_tlm_overcurrent_cam
  :field overcurrent_sram: packet.payload.adcs_fss0_tlm_overcurrent_sram
  :field cam_cnf_threshold: packet.payload.adcs_fss0_tlm_cam_cnf_threshold
  :field cam_cnf_auto_adjust: packet.payload.adcs_fss0_tlm_cam_cnf_auto_adjust
  :field cam_cnf_exposure: packet.payload.adcs_fss0_tlm_cam_cnf_exposure
  :field cam_cnf_agc: packet.payload.adcs_fss0_tlm_cam_cnf_agc
  :field cam_cnf_blue_gain: packet.payload.adcs_fss0_tlm_cam_cnf_blue_gain
  :field cam_cnf_red_gain: packet.payload.adcs_fss0_tlm_cam_cnf_red_gain
  :field cal_secs: packet.payload.adcs_mag0_tlm_cal_secs
  :field cal_nsecs: packet.payload.adcs_mag0_tlm_cal_nsecs
  :field adcs_mag0_tlm_cal_vec_x: packet.payload.adcs_mag0_tlm_cal_vec_x
  :field adcs_mag0_tlm_cal_vec_y: packet.payload.adcs_mag0_tlm_cal_vec_y
  :field adcs_mag0_tlm_cal_vec_z: packet.payload.adcs_mag0_tlm_cal_vec_z
  :field cal_is_valid: packet.payload.adcs_mag0_tlm_cal_is_valid
  :field cal_is_best: packet.payload.adcs_mag0_tlm_cal_is_best
  :field raw_secs: packet.payload.adcs_mag0_tlm_raw_secs
  :field raw_nsecs: packet.payload.adcs_mag0_tlm_raw_nsecs
  :field raw_vec_x: packet.payload.adcs_mag0_tlm_raw_vec_x
  :field raw_vec_y: packet.payload.adcs_mag0_tlm_raw_vec_y
  :field raw_vec_z: packet.payload.adcs_mag0_tlm_raw_vec_z
  :field raw_is_valid: packet.payload.adcs_mag0_tlm_raw_is_valid
  :field health_mcu_temp: packet.payload.adcs_mag0_tlm_health_mcu_temp
  :field health_mcu_current: packet.payload.adcs_mag0_tlm_health_mcu_current
  :field health_mcu_voltage: packet.payload.adcs_mag0_tlm_health_mcu_voltage
  :field health_primary_temp: packet.payload.adcs_mag0_tlm_health_primary_temp
  :field health_red_temp: packet.payload.adcs_mag0_tlm_health_red_temp
  :field adcs_gyros_tlm_raw_secs: packet.payload.adcs_gyro0_tlm_raw_secs
  :field adcs_gyros_tlm_raw_nsecs: packet.payload.adcs_gyro0_tlm_raw_nsecs
  :field raw_gyro0_rate_x: packet.payload.adcs_gyro0_tlm_raw_gyro0_rate_x
  :field raw_gyro0_rate_y: packet.payload.adcs_gyro0_tlm_raw_gyro0_rate_y
  :field raw_gyro0_rate_z: packet.payload.adcs_gyro0_tlm_raw_gyro0_rate_z
  :field raw_gyro1_rate_x: packet.payload.adcs_gyro0_tlm_raw_gyro1_rate_x
  :field raw_gyro1_rate_y: packet.payload.adcs_gyro0_tlm_raw_gyro1_rate_y
  :field raw_gyro1_rate_z: packet.payload.adcs_gyro0_tlm_raw_gyro1_rate_z
  :field raw_gyro0_is_valid: packet.payload.adcs_gyro0_tlm_raw_gyro0_is_valid
  :field raw_gyro1_is_valid: packet.payload.adcs_gyro0_tlm_raw_gyro1_is_valid
  :field adcs_gyros_tlm_cal_secs: packet.payload.adcs_gyro0_tlm_cal_secs
  :field adcs_gyros_tlm_cal_nsecs: packet.payload.adcs_gyro0_tlm_cal_nsecs
  :field cal_gyro0_rate_x: packet.payload.adcs_gyro0_tlm_cal_gyro0_rate_x
  :field cal_gyro0_rate_y: packet.payload.adcs_gyro0_tlm_cal_gyro0_rate_y
  :field cal_gyro0_rate_z: packet.payload.adcs_gyro0_tlm_cal_gyro0_rate_z
  :field cal_gyro1_rate_x: packet.payload.adcs_gyro0_tlm_cal_gyro1_rate_x
  :field cal_gyro1_rate_y: packet.payload.adcs_gyro0_tlm_cal_gyro1_rate_y
  :field cal_gyro1_rate_z: packet.payload.adcs_gyro0_tlm_cal_gyro1_rate_z
  :field cal_gyro0_is_valid: packet.payload.adcs_gyro0_tlm_cal_gyro0_is_valid
  :field cal_gyro1_is_valid: packet.payload.adcs_gyro0_tlm_cal_gyro1_is_valid
  :field controller_default_mode: packet.payload.adcs_config_tlm_controller_default_mode
  :field controller_kd: packet.payload.adcs_config_tlm_controller_kd
  :field controller_kdsun: packet.payload.adcs_config_tlm_controller_kdsun
  :field controller_kdecl: packet.payload.adcs_config_tlm_controller_kdecl
  :field controller_ks: packet.payload.adcs_config_tlm_controller_ks
  :field controller_kdf: packet.payload.adcs_config_tlm_controller_kdf
  :field controller_kn: packet.payload.adcs_config_tlm_controller_kn
  :field controller_kq: packet.payload.adcs_config_tlm_controller_kq
  :field controller_kqx: packet.payload.adcs_config_tlm_controller_kqx
  :field controller_kqy: packet.payload.adcs_config_tlm_controller_kqy
  :field controller_kqz: packet.payload.adcs_config_tlm_controller_kqz
  :field controller_kh: packet.payload.adcs_config_tlm_controller_kh
  :field controller_kp1: packet.payload.adcs_config_tlm_controller_kp1
  :field controller_kd1: packet.payload.adcs_config_tlm_controller_kd1
  :field controller_kp2: packet.payload.adcs_config_tlm_controller_kp2
  :field controller_kd2: packet.payload.adcs_config_tlm_controller_kd2
  :field controller_kp3: packet.payload.adcs_config_tlm_controller_kp3
  :field controller_kd3: packet.payload.adcs_config_tlm_controller_kd3
  :field controller_ki3: packet.payload.adcs_config_tlm_controller_ki3
  :field controller_wy_ref: packet.payload.adcs_config_tlm_controller_wy_ref
  :field controller_h_ref: packet.payload.adcs_config_tlm_controller_h_ref
  :field controller_hy_bias: packet.payload.adcs_config_tlm_controller_hy_bias
  :field controller_w_sun_yaw_ref: packet.payload.adcs_config_tlm_controller_w_sun_yaw_ref
  :field controller_sun_keepout_ang: packet.payload.adcs_config_tlm_controller_sun_keepout_ang
  :field controller_roll_limit: packet.payload.adcs_config_tlm_controller_roll_limit
  :field controller_yaw_compensate: packet.payload.adcs_config_tlm_controller_yaw_compensate
  :field controller_sun_track_ecl_en: packet.payload.adcs_config_tlm_controller_sun_track_ecl_en
  :field controller_sun_avoid_en: packet.payload.adcs_config_tlm_controller_sun_avoid_en
  :field estimator_main_default: packet.payload.adcs_config_tlm_estimator_main_default
  :field estimator_backup_default: packet.payload.adcs_config_tlm_estimator_backup_default
  :field estimator_mag_r: packet.payload.adcs_config_tlm_estimator_mag_r
  :field estimator_css_r: packet.payload.adcs_config_tlm_estimator_css_r
  :field estimator_fss_r: packet.payload.adcs_config_tlm_estimator_fss_r
  :field estimator_hss_r: packet.payload.adcs_config_tlm_estimator_hss_r
  :field estimator_str_r: packet.payload.adcs_config_tlm_estimator_str_r
  :field estimator_rkf_q: packet.payload.adcs_config_tlm_estimator_rkf_q
  :field estimator_ekf_q: packet.payload.adcs_config_tlm_estimator_ekf_q
  :field estimator_nut_deps: packet.payload.adcs_config_tlm_estimator_nut_deps
  :field estimator_nut_dpsi: packet.payload.adcs_config_tlm_estimator_nut_dpsi
  :field estimator_ekf_use_fss: packet.payload.adcs_config_tlm_estimator_ekf_use_fss
  :field estimator_ekf_use_css: packet.payload.adcs_config_tlm_estimator_ekf_use_css
  :field estimator_ekf_use_hss: packet.payload.adcs_config_tlm_estimator_ekf_use_hss
  :field estimator_ekf_use_str: packet.payload.adcs_config_tlm_estimator_ekf_use_str
  :field estimator_triad_vec1: packet.payload.adcs_config_tlm_estimator_triad_vec1
  :field estimator_triad_vec2: packet.payload.adcs_config_tlm_estimator_triad_vec2
  :field satellite_ixx: packet.payload.adcs_config_tlm_satellite_ixx
  :field satellite_iyy: packet.payload.adcs_config_tlm_satellite_iyy
  :field satellite_izz: packet.payload.adcs_config_tlm_satellite_izz
  :field satellite_ixy: packet.payload.adcs_config_tlm_satellite_ixy
  :field satellite_ixz: packet.payload.adcs_config_tlm_satellite_ixz
  :field satellite_iyz: packet.payload.adcs_config_tlm_satellite_iyz
  :field satellite_sun_point_body_x: packet.payload.adcs_config_tlm_satellite_sun_point_body_x
  :field satellite_sun_point_body_y: packet.payload.adcs_config_tlm_satellite_sun_point_body_y
  :field satellite_sun_point_body_z: packet.payload.adcs_config_tlm_satellite_sun_point_body_z
  :field satellite_tgt_track_body_x: packet.payload.adcs_config_tlm_satellite_tgt_track_body_x
  :field satellite_tgt_track_body_y: packet.payload.adcs_config_tlm_satellite_tgt_track_body_y
  :field satellite_tgt_track_body_z: packet.payload.adcs_config_tlm_satellite_tgt_track_body_z
  :field satellite_sat_track_body_x: packet.payload.adcs_config_tlm_satellite_sat_track_body_x
  :field satellite_sat_track_body_y: packet.payload.adcs_config_tlm_satellite_sat_track_body_y
  :field satellite_sat_track_body_z: packet.payload.adcs_config_tlm_satellite_sat_track_body_z
  :field orbit_sat_epoch: packet.payload.adcs_config_tlm_orbit_sat_epoch
  :field orbit_sat_incl: packet.payload.adcs_config_tlm_orbit_sat_incl
  :field orbit_sat_raan: packet.payload.adcs_config_tlm_orbit_sat_raan
  :field orbit_sat_eccen: packet.payload.adcs_config_tlm_orbit_sat_eccen
  :field orbit_sat_ap: packet.payload.adcs_config_tlm_orbit_sat_ap
  :field orbit_sat_ma: packet.payload.adcs_config_tlm_orbit_sat_ma
  :field orbit_sat_mm: packet.payload.adcs_config_tlm_orbit_sat_mm
  :field orbit_sat_bstar: packet.payload.adcs_config_tlm_orbit_sat_bstar
  :field orbit_target_epoch: packet.payload.adcs_config_tlm_orbit_target_epoch
  :field orbit_target_incl: packet.payload.adcs_config_tlm_orbit_target_incl
  :field orbit_target_raan: packet.payload.adcs_config_tlm_orbit_target_raan
  :field orbit_target_eccen: packet.payload.adcs_config_tlm_orbit_target_eccen
  :field orbit_target_ap: packet.payload.adcs_config_tlm_orbit_target_ap
  :field orbit_target_ma: packet.payload.adcs_config_tlm_orbit_target_ma
  :field orbit_target_mm: packet.payload.adcs_config_tlm_orbit_target_mm
  :field orbit_target_bstar: packet.payload.adcs_config_tlm_orbit_target_bstar
  :field node_sel_rwl: packet.payload.adcs_config_tlm_node_sel_rwl
  :field node_sel_mag: packet.payload.adcs_config_tlm_node_sel_mag
  :field node_sel_fss: packet.payload.adcs_config_tlm_node_sel_fss
  :field node_sel_hss: packet.payload.adcs_config_tlm_node_sel_hss
  :field node_sel_gyro: packet.payload.adcs_config_tlm_node_sel_gyro
  :field node_sel_str: packet.payload.adcs_config_tlm_node_sel_str
  :field node_sel_gnss: packet.payload.adcs_config_tlm_node_sel_gnss
  :field node_sel_ext: packet.payload.adcs_config_tlm_node_sel_ext
  :field rwl_rwl0_iw: packet.payload.adcs_config_tlm_rwl_rwl0_iw
  :field rwl_rwl0_hmax: packet.payload.adcs_config_tlm_rwl_rwl0_hmax
  :field rwl_rwl0_nmax: packet.payload.adcs_config_tlm_rwl_rwl0_nmax
  :field rwl_rwl1_iw: packet.payload.adcs_config_tlm_rwl_rwl1_iw
  :field rwl_rwl1_hmax: packet.payload.adcs_config_tlm_rwl_rwl1_hmax
  :field rwl_rwl1_nmax: packet.payload.adcs_config_tlm_rwl_rwl1_nmax
  :field rwl_rwl2_iw: packet.payload.adcs_config_tlm_rwl_rwl2_iw
  :field rwl_rwl2_hmax: packet.payload.adcs_config_tlm_rwl_rwl2_hmax
  :field rwl_rwl2_nmax: packet.payload.adcs_config_tlm_rwl_rwl2_nmax
  :field rwl_rwl3_iw: packet.payload.adcs_config_tlm_rwl_rwl3_iw
  :field rwl_rwl3_hmax: packet.payload.adcs_config_tlm_rwl_rwl3_hmax
  :field rwl_rwl3_nmax: packet.payload.adcs_config_tlm_rwl_rwl3_nmax
  :field rwl_n_del: packet.payload.adcs_config_tlm_rwl_n_del
  :field rwl_scheme: packet.payload.adcs_config_tlm_rwl_scheme
  :field rwl_fail_id: packet.payload.adcs_config_tlm_rwl_fail_id
  :field rwl_pyr_hnom: packet.payload.adcs_config_tlm_rwl_pyr_hnom
  :field rwl_pyr_tilt_angle: packet.payload.adcs_config_tlm_rwl_pyr_tilt_angle
  :field asgp4_batch_size: packet.payload.adcs_config_tlm_asgp4_batch_size
  :field asgp4_max_time_between: packet.payload.adcs_config_tlm_asgp4_max_time_between
  :field asgp4_max_pos_err: packet.payload.adcs_config_tlm_asgp4_max_pos_err
  :field asgp4_time_gain: packet.payload.adcs_config_tlm_asgp4_time_gain
  :field asgp4_update_raan_incl: packet.payload.adcs_config_tlm_asgp4_update_raan_incl
  :field asgp4_update_eccen: packet.payload.adcs_config_tlm_asgp4_update_eccen
  :field asgp4_update_ap_ma: packet.payload.adcs_config_tlm_asgp4_update_ap_ma
  :field asgp4_update_time: packet.payload.adcs_config_tlm_asgp4_update_time
  :field mtq0_current_peak_pos: packet.payload.adcs_torquers_tlm_mtq0_current_peak_pos
  :field mtq0_current_avg_pos: packet.payload.adcs_torquers_tlm_mtq0_current_avg_pos
  :field mtq0_current_peak_neg: packet.payload.adcs_torquers_tlm_mtq0_current_peak_neg
  :field mtq0_current_avg_neg: packet.payload.adcs_torquers_tlm_mtq0_current_avg_neg
  :field mtq0_polarity: packet.payload.adcs_torquers_tlm_mtq0_polarity
  :field mtq0_cmd_dipole: packet.payload.adcs_torquers_tlm_mtq0_cmd_dipole
  :field mtq0_cmd_torque: packet.payload.adcs_torquers_tlm_mtq0_cmd_torque
  :field mtq0_cmd_on_time: packet.payload.adcs_torquers_tlm_mtq0_cmd_on_time
  :field mtq1_current_peak_pos: packet.payload.adcs_torquers_tlm_mtq1_current_peak_pos
  :field mtq1_current_avg_pos: packet.payload.adcs_torquers_tlm_mtq1_current_avg_pos
  :field mtq1_current_peak_neg: packet.payload.adcs_torquers_tlm_mtq1_current_peak_neg
  :field mtq1_current_avg_neg: packet.payload.adcs_torquers_tlm_mtq1_current_avg_neg
  :field mtq1_polarity: packet.payload.adcs_torquers_tlm_mtq1_polarity
  :field mtq1_cmd_dipole: packet.payload.adcs_torquers_tlm_mtq1_cmd_dipole
  :field mtq1_cmd_torque: packet.payload.adcs_torquers_tlm_mtq1_cmd_torque
  :field mtq1_cmd_on_time: packet.payload.adcs_torquers_tlm_mtq1_cmd_on_time
  :field mtq2_current_peak_pos: packet.payload.adcs_torquers_tlm_mtq2_current_peak_pos
  :field mtq2_current_avg_pos: packet.payload.adcs_torquers_tlm_mtq2_current_avg_pos
  :field mtq2_current_peak_neg: packet.payload.adcs_torquers_tlm_mtq2_current_peak_neg
  :field mtq2_current_avg_neg: packet.payload.adcs_torquers_tlm_mtq2_current_avg_neg
  :field mtq2_polarity: packet.payload.adcs_torquers_tlm_mtq2_polarity
  :field mtq2_cmd_dipole: packet.payload.adcs_torquers_tlm_mtq2_cmd_dipole
  :field mtq2_cmd_torque: packet.payload.adcs_torquers_tlm_mtq2_cmd_torque
  :field mtq2_cmd_on_time: packet.payload.adcs_torquers_tlm_mtq2_cmd_on_time
  :field stack_x: packet.payload.adcs_mount_config_tlm_stack_x
  :field stack_y: packet.payload.adcs_mount_config_tlm_stack_y
  :field stack_z: packet.payload.adcs_mount_config_tlm_stack_z
  :field mtq0: packet.payload.adcs_mount_config_tlm_mtq0
  :field mtq1: packet.payload.adcs_mount_config_tlm_mtq1
  :field mtq2: packet.payload.adcs_mount_config_tlm_mtq2
  :field rwl0: packet.payload.adcs_mount_config_tlm_rwl0
  :field rwl1: packet.payload.adcs_mount_config_tlm_rwl1
  :field rwl2: packet.payload.adcs_mount_config_tlm_rwl2
  :field rwl3: packet.payload.adcs_mount_config_tlm_rwl3
  :field rwl_pyr_alpha: packet.payload.adcs_mount_config_tlm_rwl_pyr_alpha
  :field rwl_pyr_beta: packet.payload.adcs_mount_config_tlm_rwl_pyr_beta
  :field rwl_pyr_gamma: packet.payload.adcs_mount_config_tlm_rwl_pyr_gamma
  :field css0: packet.payload.adcs_mount_config_tlm_css0
  :field css1: packet.payload.adcs_mount_config_tlm_css1
  :field css2: packet.payload.adcs_mount_config_tlm_css2
  :field css3: packet.payload.adcs_mount_config_tlm_css3
  :field css4: packet.payload.adcs_mount_config_tlm_css4
  :field css5: packet.payload.adcs_mount_config_tlm_css5
  :field css6: packet.payload.adcs_mount_config_tlm_css6
  :field css7: packet.payload.adcs_mount_config_tlm_css7
  :field css8: packet.payload.adcs_mount_config_tlm_css8
  :field css9: packet.payload.adcs_mount_config_tlm_css9
  :field fss0_alpha: packet.payload.adcs_mount_config_tlm_fss0_alpha
  :field fss0_beta: packet.payload.adcs_mount_config_tlm_fss0_beta
  :field fss0_gamma: packet.payload.adcs_mount_config_tlm_fss0_gamma
  :field fss1_alpha: packet.payload.adcs_mount_config_tlm_fss1_alpha
  :field fss1_beta: packet.payload.adcs_mount_config_tlm_fss1_beta
  :field fss1_gamma: packet.payload.adcs_mount_config_tlm_fss1_gamma
  :field fss2_alpha: packet.payload.adcs_mount_config_tlm_fss2_alpha
  :field fss2_beta: packet.payload.adcs_mount_config_tlm_fss2_beta
  :field fss2_gamma: packet.payload.adcs_mount_config_tlm_fss2_gamma
  :field fss3_alpha: packet.payload.adcs_mount_config_tlm_fss3_alpha
  :field fss3_beta: packet.payload.adcs_mount_config_tlm_fss3_beta
  :field fss3_gamma: packet.payload.adcs_mount_config_tlm_fss3_gamma
  :field hss0_alpha: packet.payload.adcs_mount_config_tlm_hss0_alpha
  :field hss0_beta: packet.payload.adcs_mount_config_tlm_hss0_beta
  :field hss0_gamma: packet.payload.adcs_mount_config_tlm_hss0_gamma
  :field hss1_alpha: packet.payload.adcs_mount_config_tlm_hss1_alpha
  :field hss1_beta: packet.payload.adcs_mount_config_tlm_hss1_beta
  :field hss1_gamma: packet.payload.adcs_mount_config_tlm_hss1_gamma
  :field mag0_alpha: packet.payload.adcs_mount_config_tlm_mag0_alpha
  :field mag0_beta: packet.payload.adcs_mount_config_tlm_mag0_beta
  :field mag0_gamma: packet.payload.adcs_mount_config_tlm_mag0_gamma
  :field mag1_alpha: packet.payload.adcs_mount_config_tlm_mag1_alpha
  :field mag1_beta: packet.payload.adcs_mount_config_tlm_mag1_beta
  :field mag1_gamma: packet.payload.adcs_mount_config_tlm_mag1_gamma
  :field str0_alpha: packet.payload.adcs_mount_config_tlm_str0_alpha
  :field str0_beta: packet.payload.adcs_mount_config_tlm_str0_beta
  :field str0_gamma: packet.payload.adcs_mount_config_tlm_str0_gamma
  :field str1_alpha: packet.payload.adcs_mount_config_tlm_str1_alpha
  :field str1_beta: packet.payload.adcs_mount_config_tlm_str1_beta
  :field str1_gamma: packet.payload.adcs_mount_config_tlm_str1_gamma
  :field ext_sensor0_alpha: packet.payload.adcs_mount_config_tlm_ext_sensor0_alpha
  :field ext_sensor0_beta: packet.payload.adcs_mount_config_tlm_ext_sensor0_beta
  :field ext_sensor0_gamma: packet.payload.adcs_mount_config_tlm_ext_sensor0_gamma
  :field ext_sensor1_alpha: packet.payload.adcs_mount_config_tlm_ext_sensor1_alpha
  :field ext_sensor1_beta: packet.payload.adcs_mount_config_tlm_ext_sensor1_beta
  :field ext_sensor1_gamma: packet.payload.adcs_mount_config_tlm_ext_sensor1_gamma
  :field ext_gyr0_axis1: packet.payload.adcs_mount_config_tlm_ext_gyr0_axis1
  :field ext_gyr0_axis2: packet.payload.adcs_mount_config_tlm_ext_gyr0_axis2
  :field ext_gyr0_axis3: packet.payload.adcs_mount_config_tlm_ext_gyr0_axis3
  :field ext_gyr1_axis1: packet.payload.adcs_mount_config_tlm_ext_gyr1_axis1
  :field ext_gyr1_axis2: packet.payload.adcs_mount_config_tlm_ext_gyr1_axis2
  :field ext_gyr1_axis3: packet.payload.adcs_mount_config_tlm_ext_gyr1_axis3
  :field op_mode: packet.payload.adcs_state_tlm_op_mode
  :field cmd_est_mode_main: packet.payload.adcs_state_tlm_cmd_est_mode_main
  :field cmd_est_mode_backup: packet.payload.adcs_state_tlm_cmd_est_mode_backup
  :field cmd_con_mode_mode: packet.payload.adcs_state_tlm_cmd_con_mode_mode
  :field cmd_con_mode_mag_con_timeout: packet.payload.adcs_state_tlm_cmd_con_mode_mag_con_timeout
  :field actual_est_mode_main: packet.payload.adcs_state_tlm_actual_est_mode_main
  :field actual_est_mode_backup: packet.payload.adcs_state_tlm_actual_est_mode_backup
  :field actual_con_mode_mode: packet.payload.adcs_state_tlm_actual_con_mode_mode
  :field actual_con_mode_mag_con_timeout: packet.payload.adcs_state_tlm_actual_con_mode_mag_con_timeout
  :field est_highres_secs: packet.payload.adcs_state_tlm_est_highres_secs
  :field est_highres_nsecs: packet.payload.adcs_state_tlm_est_highres_nsecs
  :field est_highres_quat_q0: packet.payload.adcs_state_tlm_est_highres_quat_q0
  :field est_highres_quat_q1: packet.payload.adcs_state_tlm_est_highres_quat_q1
  :field est_highres_quat_q2: packet.payload.adcs_state_tlm_est_highres_quat_q2
  :field est_highres_quat_q3: packet.payload.adcs_state_tlm_est_highres_quat_q3
  :field est_highres_rate_orc_x: packet.payload.adcs_state_tlm_est_highres_rate_orc_x
  :field est_highres_rate_orc_y: packet.payload.adcs_state_tlm_est_highres_rate_orc_y
  :field est_highres_rate_orc_z: packet.payload.adcs_state_tlm_est_highres_rate_orc_z
  :field est_backup_secs: packet.payload.adcs_state_tlm_est_backup_secs
  :field est_backup_nsecs: packet.payload.adcs_state_tlm_est_backup_nsecs
  :field est_backup_rpy_roll: packet.payload.adcs_state_tlm_est_backup_rpy_roll
  :field est_backup_rpy_pitch: packet.payload.adcs_state_tlm_est_backup_rpy_pitch
  :field est_backup_rpy_yaw: packet.payload.adcs_state_tlm_est_backup_rpy_yaw
  :field est_backup_quat_q0: packet.payload.adcs_state_tlm_est_backup_quat_q0
  :field est_backup_quat_q1: packet.payload.adcs_state_tlm_est_backup_quat_q1
  :field est_backup_quat_q2: packet.payload.adcs_state_tlm_est_backup_quat_q2
  :field est_backup_quat_q3: packet.payload.adcs_state_tlm_est_backup_quat_q3
  :field est_backup_gyro_bias_x: packet.payload.adcs_state_tlm_est_backup_gyro_bias_x
  :field est_backup_gyro_bias_y: packet.payload.adcs_state_tlm_est_backup_gyro_bias_y
  :field est_backup_gyro_bias_z: packet.payload.adcs_state_tlm_est_backup_gyro_bias_z
  :field est_backup_rate_orc_x: packet.payload.adcs_state_tlm_est_backup_rate_orc_x
  :field est_backup_rate_orc_y: packet.payload.adcs_state_tlm_est_backup_rate_orc_y
  :field est_backup_rate_orc_z: packet.payload.adcs_state_tlm_est_backup_rate_orc_z
  :field est_backup_rate_irc_x: packet.payload.adcs_state_tlm_est_backup_rate_irc_x
  :field est_backup_rate_irc_y: packet.payload.adcs_state_tlm_est_backup_rate_irc_y
  :field est_backup_rate_irc_z: packet.payload.adcs_state_tlm_est_backup_rate_irc_z
  :field est_backup_gyr_torque_x: packet.payload.adcs_state_tlm_est_backup_gyr_torque_x
  :field est_backup_gyr_torque_y: packet.payload.adcs_state_tlm_est_backup_gyr_torque_y
  :field est_backup_gyr_torque_z: packet.payload.adcs_state_tlm_est_backup_gyr_torque_z
  :field est_backup_innov_x: packet.payload.adcs_state_tlm_est_backup_innov_x
  :field est_backup_innov_y: packet.payload.adcs_state_tlm_est_backup_innov_y
  :field est_backup_innov_z: packet.payload.adcs_state_tlm_est_backup_innov_z
  :field est_backup_stddev_rate_x: packet.payload.adcs_state_tlm_est_backup_stddev_rate_x
  :field est_backup_stddev_rate_y: packet.payload.adcs_state_tlm_est_backup_stddev_rate_y
  :field est_backup_stddev_rate_z: packet.payload.adcs_state_tlm_est_backup_stddev_rate_z
  :field est_backup_stddev_q0: packet.payload.adcs_state_tlm_est_backup_stddev_q0
  :field est_backup_stddev_q1: packet.payload.adcs_state_tlm_est_backup_stddev_q1
  :field est_backup_stddev_q2: packet.payload.adcs_state_tlm_est_backup_stddev_q2
  :field est_backup_mode_active: packet.payload.adcs_state_tlm_est_backup_mode_active
  :field adcs_controller_tlm_secs: packet.payload.adcs_controller_tlm_secs
  :field adcs_controller_tlm_nsecs: packet.payload.adcs_controller_tlm_nsecs
  :field rpy_cmd_roll: packet.payload.adcs_controller_tlm_rpy_cmd_roll
  :field rpy_cmd_pitch: packet.payload.adcs_controller_tlm_rpy_cmd_pitch
  :field rpy_cmd_yaw: packet.payload.adcs_controller_tlm_rpy_cmd_yaw
  :field rpy_err_roll: packet.payload.adcs_controller_tlm_rpy_err_roll
  :field rpy_err_pitch: packet.payload.adcs_controller_tlm_rpy_err_pitch
  :field rpy_err_yaw: packet.payload.adcs_controller_tlm_rpy_err_yaw
  :field tgt_ref_lat: packet.payload.adcs_controller_tlm_tgt_ref_lat
  :field tgt_ref_lon: packet.payload.adcs_controller_tlm_tgt_ref_lon
  :field tgt_ref_alt: packet.payload.adcs_controller_tlm_tgt_ref_alt
  :field quat_err_q0: packet.payload.adcs_controller_tlm_quat_err_q0
  :field quat_err_q1: packet.payload.adcs_controller_tlm_quat_err_q1
  :field quat_err_q2: packet.payload.adcs_controller_tlm_quat_err_q2
  :field rwl0_cmd_speed: packet.payload.adcs_controller_tlm_rwl0_cmd_speed
  :field rwl1_cmd_speed: packet.payload.adcs_controller_tlm_rwl1_cmd_speed
  :field rwl2_cmd_speed: packet.payload.adcs_controller_tlm_rwl2_cmd_speed
  :field rwl3_cmd_speed: packet.payload.adcs_controller_tlm_rwl3_cmd_speed
  :field rwl0_cmd_mom: packet.payload.adcs_controller_tlm_rwl0_cmd_mom
  :field rwl1_cmd_mom: packet.payload.adcs_controller_tlm_rwl1_cmd_mom
  :field rwl2_cmd_mom: packet.payload.adcs_controller_tlm_rwl2_cmd_mom
  :field rwl3_cmd_mom: packet.payload.adcs_controller_tlm_rwl3_cmd_mom
  :field rwl0_cmd_torque: packet.payload.adcs_controller_tlm_rwl0_cmd_torque
  :field rwl1_cmd_torque: packet.payload.adcs_controller_tlm_rwl1_cmd_torque
  :field rwl2_cmd_torque: packet.payload.adcs_controller_tlm_rwl2_cmd_torque
  :field rwl3_cmd_torque: packet.payload.adcs_controller_tlm_rwl3_cmd_torque
  :field adcs_controller_tlm_mtq0_cmd_dipole: packet.payload.adcs_controller_tlm_mtq0_cmd_dipole
  :field adcs_controller_tlm_mtq1_cmd_dipole: packet.payload.adcs_controller_tlm_mtq1_cmd_dipole
  :field adcs_controller_tlm_mtq2_cmd_dipole: packet.payload.adcs_controller_tlm_mtq2_cmd_dipole
  :field adcs_controller_tlm_mtq0_cmd_torque: packet.payload.adcs_controller_tlm_mtq0_cmd_torque
  :field adcs_controller_tlm_mtq1_cmd_torque: packet.payload.adcs_controller_tlm_mtq1_cmd_torque
  :field adcs_controller_tlm_mtq2_cmd_torque: packet.payload.adcs_controller_tlm_mtq2_cmd_torque
  :field adcs_controller_tlm_mtq0_cmd_on_time: packet.payload.adcs_controller_tlm_mtq0_cmd_on_time
  :field adcs_controller_tlm_mtq1_cmd_on_time: packet.payload.adcs_controller_tlm_mtq1_cmd_on_time
  :field adcs_controller_tlm_mtq2_cmd_on_time: packet.payload.adcs_controller_tlm_mtq2_cmd_on_time
  :field con_timeout: packet.payload.adcs_controller_tlm_con_timeout
  :field con_mode_active: packet.payload.adcs_controller_tlm_con_mode_active
  :field rwl0_error_flag: packet.payload.adcs_controller_tlm_rwl0_error_flag
  :field rwl1_error_flag: packet.payload.adcs_controller_tlm_rwl1_error_flag
  :field rwl2_error_flag: packet.payload.adcs_controller_tlm_rwl2_error_flag
  :field rwl3_error_flag: packet.payload.adcs_controller_tlm_rwl3_error_flag
  :field rwl0_active_flag: packet.payload.adcs_controller_tlm_rwl0_active_flag
  :field rwl1_active_flag: packet.payload.adcs_controller_tlm_rwl1_active_flag
  :field rwl2_active_flag: packet.payload.adcs_controller_tlm_rwl2_active_flag
  :field rwl3_active_flag: packet.payload.adcs_controller_tlm_rwl3_active_flag
  :field stage: packet.payload.adcs_controller_tlm_stage
  :field tm_time_p_tm_sec: packet.payload.tm_time_p_tm_sec
  :field tm_time_p_tm_min: packet.payload.tm_time_p_tm_min
  :field tm_time_p_tm_hour: packet.payload.tm_time_p_tm_hour
  :field tm_time_p_tm_mday: packet.payload.tm_time_p_tm_mday
  :field tm_time_p_tm_mon: packet.payload.tm_time_p_tm_mon
  :field tm_time_p_tm_year: packet.payload.tm_time_p_tm_year
  :field tm_time_p_tm_wday: packet.payload.tm_time_p_tm_wday
  :field tm_time_p_tm_yday: packet.payload.tm_time_p_tm_yday
  :field tm_time_p_tm_isdst: packet.payload.tm_time_p_tm_isdst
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
            - 17515
            - 17516
        doc: 'Accepted: 0x446B, 0x446C.'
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
            210: power_tlm_packet
            211: adcs_fss0_tlm_packet
            212: adcs_mag0_tlm_packet
            213: adcs_gyros_tlm_packet
            214: adcs_config_tlm_packet
            215: adcs_torquers_tlm_packet
            216: adcs_mount_config_tlm_packet
            217: adcs_state_tlm_packet
            218: adcs_controller_tlm_packet
            300: wod_eps_telemetry_packet
            301: wod_eps_status_packet
            302: wod_subsystems_status_packet
            303: wod_bat_status_packet
            304: wod_bat_tlm_packet
            305: wod_adcs_cubesense_tlm_packet
            306: wod_adcs_cubecomputer_tlm_packet
            307: wod_power_tlm_packet
            308: wod_adcs_state_tlm_packet
            309: wod_adcs_fss0_tlm_packet
            310: wod_adcs_mag0_tlm_packet
            311: wod_adcs_gyro0_tlm_packet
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
      - id: uhf_radio_params_tx_wait_ms
        type: u4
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
      - id: sband_radio_params_tx_wait_ms
        type: b32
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
      - id: eps_telemetry_p_iidiode_out
        type: f4
        doc: 'BCR output current. Uncalibrated equation: 0.014662757 x ADC Count (A)'
      - id: eps_telemetry_p_vidiode_out
        type: f4
        doc: 'BCR output voltage. Uncalibrated equation: 0.008993157 x ADC Count (V)'
      - id: eps_telemetry_p_i3v3_drw
        type: f4
        doc: '3V3 Current Draw of EPS. Uncalibrated equation: 0.001327547 x ADC Count (A)'
      - id: eps_telemetry_p_i5v_drw
        type: f4
        doc: '5V Current Draw of EPS. Uncalibrated equation: 0.001327547 x ADC Count (A)'
      - id: eps_telemetry_p_ipcm12v
        type: f4
        doc: 'Output Current of 12V Bus. Uncalibrated equation: 0.002066632361 x ADC Count (A)'
      - id: eps_telemetry_p_vpcm12v
        type: f4
        doc: 'Output Voltage of 12V Bus. Uncalibrated equation: 0.01349 x ADC Count (V)'
      - id: eps_telemetry_p_ipcmbatv
        type: f4
        doc: 'Output Current of Battery Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: eps_telemetry_p_vpcmbatv
        type: f4
        doc: 'Output Voltage of Battery Bus. Uncalibrated equation: 0.008978 x ADC Count (V)'
      - id: eps_telemetry_p_ipcm5v
        type: f4
        doc: 'Output Current of 5V Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: eps_telemetry_p_vpcm5v
        type: f4
        doc: 'Output Voltage of 5V Bus. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_ipcm3v3
        type: f4
        doc: 'Output Current of 3.3V Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: eps_telemetry_p_vpcm3v3
        type: f4
        doc: 'Output Voltage of 3.3V Bus. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_vsw4
        type: f4
        doc: 'Output Voltage Switch 4. Uncalibrated equation: 0.008993 x ADC Count (V)'
      - id: eps_telemetry_p_isw4
        type: f4
        doc: 'Output Current Switch 4. Uncalibrated equation: 0.006239 x ADC Count (A)'
      - id: eps_telemetry_p_vsw5
        type: f4
        doc: 'Output Voltage Switch 5. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_isw5
        type: f4
        doc: 'Output Current Switch 5. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw6
        type: f4
        doc: 'Output Voltage Switch 6. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_isw6
        type: f4
        doc: 'Output Current Switch 6. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw7
        type: f4
        doc: 'Output Voltage Switch 7. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_isw7
        type: f4
        doc: 'Output Current Switch 7. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw8
        type: f4
        doc: 'Output Voltage Switch 8. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_isw8
        type: f4
        doc: 'Output Current Switch 8. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw9
        type: f4
        doc: 'Output Voltage Switch 9. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_isw9
        type: f4
        doc: 'Output Current Switch 9. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw10
        type: f4
        doc: 'Output Voltage Switch 10. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_isw10
        type: f4
        doc: 'Output Current Switch 10. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_tbrd
        type: f4
        doc: 'Motherboard Temperature. Uncalibrated equation: (0.372434 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr1
        type: f4
        doc: 'Voltage feeding BCR1. Uncalibrated Conversion Equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr1a
        type: f4
        doc: 'Current BCR1, Connector SA1A. Uncalibrated Conversion Equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr1b
        type: f4
        doc: 'Current BCR1, Connector SA1B. Uncalibrated Conversion Equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr1a
        type: f4
        doc: 'Array Temp, Connector SA1A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr1b
        type: f4
        doc: 'Array Temp, Connector SA1B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr2
        type: f4
        doc: 'Voltage feeding BCR2. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr2a
        type: f4
        doc: 'Current BCR2, Connector SA2A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr2b
        type: f4
        doc: 'Current BCR2, Connector SA2B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr2a
        type: f4
        doc: 'Array Temp, Connector SA2A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr2b
        type: f4
        doc: 'Array Temp, Connector SA2B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr3
        type: f4
        doc: 'Voltage feeding BCR3. Uncalibrated equation: 0.0099706 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr3a
        type: f4
        doc: 'Current BCR3, Connector SA3A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr3b
        type: f4
        doc: 'Current BCR3, Connector SA3B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr3a
        type: f4
        doc: 'Array Temp, Connector SA3A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr3b
        type: f4
        doc: 'Array Temp, Connector SA3B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr4
        type: f4
        doc: 'Voltage feeding BCR4. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr4a
        type: f4
        doc: 'Current BCR4, Connector SA4A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr4b
        type: f4
        doc: 'Current BCR4, Connector SA4B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr4a
        type: f4
        doc: 'Array Temp, Connector SA4A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr4b
        type: f4
        doc: 'Array Temp, Connector SA4B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr5
        type: f4
        doc: 'Voltage feeding BCR5. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr5a
        type: f4
        doc: 'Current BCR5, Connector SA5A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr5b
        type: f4
        doc: 'Current BCR5, Connector SA5B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr5a
        type: f4
        doc: 'Array Temp, Connector SA5A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr5b
        type: f4
        doc: 'Array Temp, Connector SA5B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr6
        type: f4
        doc: 'Voltage feeding BCR6. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr6a
        type: f4
        doc: 'Current BCR6, Connector SA6A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr6b
        type: f4
        doc: 'Current BCR6, Connector SA6B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr6a
        type: f4
        doc: 'Array Temp, Connector SA6A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr6b
        type: f4
        doc: 'Array Temp, Connector SA6B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr7
        type: f4
        doc: 'Voltage feeding BCR7. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr7a
        type: f4
        doc: 'Current BCR7, Connector SA7A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr7b
        type: f4
        doc: 'Current BCR7, Connector SA7B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr7a
        type: f4
        doc: 'Array Temp, Connector SA7A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr7b
        type: f4
        doc: 'Array Temp, Connector SA7B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr8
        type: f4
        doc: 'Voltage feeding BCR8. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr8a
        type: f4
        doc: 'Current BCR8, Connector SA8A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr8b
        type: f4
        doc: 'Current BCR8, Connector SA8B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr8a
        type: f4
        doc: 'Array Temp, Connector SA8A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr8b
        type: f4
        doc: 'Array Temp, Connector SA8B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr9
        type: f4
        doc: 'Voltage feeding BCR9. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr9a
        type: f4
        doc: 'Current BCR9, Connector SA9A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr9b
        type: f4
        doc: 'Current BCR9, Connector SA9B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr9a
        type: f4
        doc: 'Array Temp, Connector SA9A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr9b
        type: f4
        doc: 'Array Temp, Connector SA9B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tlm_tbrd_db
        type: f4
        doc: 'Daughterboard Temperature. Uncalibrated equation: (0.372434 x ADC Count) - 273.15 (°C)'
  eps_status_packet:
    seq:
      - id: eps_status_p_eps_board_status
        type: u4
      - id: eps_status_p_eps_last_error
        type: u4
      - id: eps_status_p_eps_version
        type: u4
      - id: eps_status_p_eps_checksum
        type: u4
      - id: eps_status_p_eps_revision
        type: u4
      - id: eps_status_p_eps_communications_watchdog_period
        type: u2
      - id: eps_status_p_eps_number_of_brownout_resets
        type: u4
      - id: eps_status_p_eps_number_of_auto_software_resets
        type: u4
      - id: eps_status_p_eps_number_of_manual_resets
        type: u4
      - id: eps_status_p_eps_number_of_comms_wdt_resets
        type: u2
      - id: eps_status_p_eps_actual_state_of_all_pdms
        type: u4
      - id: eps_status_p_eps_expected_state_of_all_pdms
        type: u4
      - id: eps_status_p_eps_initial_state_of_all_pdms
        type: u4
      - id: eps_status_p_eps_pdm_4_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_4_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_4_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_5_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_5_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_5_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_6_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_6_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_6_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_7_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_7_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_7_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_8_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_8_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_8_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_9_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_9_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_9_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_10_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_10_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_10_current_timer_value
        type: u2
  subsystems_states_packet:
    seq:
      - id: subsys_status_p_eps_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_eps_error_code_raw
        type: b32
      - id: subsys_status_p_adcs_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_adcs_error_code_raw
        type: b32
      - id: subsys_status_p_gnss_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_gnss_error_code_raw
        type: b32
      - id: subsys_status_p_clk_tree_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_clk_tree_error_code
        type: s4
      - id: subsys_status_p_gnss_eth_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_gnss_eth_error_code_raw
        type: b32
      - id: subsys_status_p_payload_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_payload_error_code_raw
        type: b32
    instances:
      subsys_status_p_eps_error_code:
        value: 'subsys_status_p_eps_error_code_raw >= 2147483648 ? subsys_status_p_eps_error_code_raw - 4294967296 : subsys_status_p_eps_error_code_raw'
      subsys_status_p_adcs_error_code:
        value: 'subsys_status_p_adcs_error_code_raw >= 2147483648 ? subsys_status_p_adcs_error_code_raw - 4294967296 : subsys_status_p_adcs_error_code_raw'
      subsys_status_p_gnss_error_code:
        value: 'subsys_status_p_gnss_error_code_raw >= 2147483648 ? subsys_status_p_gnss_error_code_raw - 4294967296 : subsys_status_p_gnss_error_code_raw'
      subsys_status_p_gnss_eth_error_code:
        value: 'subsys_status_p_gnss_eth_error_code_raw >= 2147483648 ? subsys_status_p_gnss_eth_error_code_raw - 4294967296
          : subsys_status_p_gnss_eth_error_code_raw'
      subsys_status_p_payload_error_code:
        value: 'subsys_status_p_payload_error_code_raw >= 2147483648 ? subsys_status_p_payload_error_code_raw - 4294967296
          : subsys_status_p_payload_error_code_raw'
  bat_status_packet:
    seq:
      - id: bat_status_p_bat_board_status
        type: u2
      - id: bat_status_p_bat_last_error
        type: u2
      - id: bat_status_p_bat_version
        type: u2
      - id: bat_status_p_bat_checksum
        type: u2
      - id: bat_status_p_bat_number_of_brownout_resets
        type: u2
      - id: bat_status_p_bat_number_of_auto_software_resets
        type: u4
      - id: bat_status_p_bat_number_of_manual_resets
        type: u2
      - id: bat_status_p_bat_heater_controller_status
        type: u2
  bat_tlm_packet:
    seq:
      - id: bat_tlm_p_bat_vbat
        type: f4
      - id: bat_tlm_p_bat_ibat
        type: f4
      - id: bat_tlm_p_bat_idirbat
        type: b1
        enum: bat_charging_state
      - id: bat_tlm_p_bat_tbrd_bits
        type: b32
      - id: bat_tlm_p_bat_ipcm5v_bits
        type: b32
      - id: bat_tlm_p_bat_vpcm5v_bits
        type: b32
      - id: bat_tlm_p_bat_ipcm3v3_bits
        type: b32
      - id: bat_tlm_p_bat_vpcm3v3_bits
        type: b32
      - id: bat_tlm_p_bat_tbat1_bits
        type: b32
      - id: bat_tlm_p_bat_hbat1
        type: b1
      - id: bat_tlm_p_bat_tbat2_bits
        type: b32
      - id: bat_tlm_p_bat_hbat2
        type: b1
      - id: bat_tlm_p_bat_tbat3_bits
        type: b32
      - id: bat_tlm_p_bat_hbat3
        type: b1
      - id: bat_tlm_p_bat_tbat4_bits
        type: b32
      - id: bat_tlm_p_bat_hbat4
        type: b1
    instances:
      bat_tlm_p_bat_tbrd:
        value: '((bat_tlm_p_bat_tbrd_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbrd_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbrd_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbrd_bits & 8388607) / 8388608.0) * (1
          << (((bat_tlm_p_bat_tbrd_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbrd_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((bat_tlm_p_bat_tbrd_bits >> 23) & 255)))))'
      bat_tlm_p_bat_ipcm5v:
        value: '((bat_tlm_p_bat_ipcm5v_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255) == 0 ?
          0.0 : (((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_ipcm5v_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_ipcm5v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255)))))'
      bat_tlm_p_bat_vpcm5v:
        value: '((bat_tlm_p_bat_vpcm5v_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255) == 0 ?
          0.0 : (((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_vpcm5v_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_vpcm5v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255)))))'
      bat_tlm_p_bat_ipcm3v3:
        value: '((bat_tlm_p_bat_ipcm3v3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255) == 0
          ? 0.0 : (((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_ipcm3v3_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_ipcm3v3_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255)))))'
      bat_tlm_p_bat_vpcm3v3:
        value: '((bat_tlm_p_bat_vpcm3v3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255) == 0
          ? 0.0 : (((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_vpcm3v3_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_vpcm3v3_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat1:
        value: '((bat_tlm_p_bat_tbat1_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat1_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat1_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat1_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat1_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat1_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat1_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat2:
        value: '((bat_tlm_p_bat_tbat2_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat2_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat2_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat2_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat2_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat2_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat2_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat3:
        value: '((bat_tlm_p_bat_tbat3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat3_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat3_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat3_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat3_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat3_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat3_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat4:
        value: '((bat_tlm_p_bat_tbat4_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat4_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat4_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat4_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat4_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat4_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat4_bits >> 23) & 255)))))'
  adcs_cubesense_tlm_packet:
    seq:
      - id: adcs_cubesense_tlm_p_mcu_current
        type: f4
      - id: adcs_cubesense_tlm_p_mcu_voltage
        type: f4
      - id: adcs_cubesense_tlm_p_mcu_temperature
        type: f4
      - id: adcs_cubesense_tlm_p_cam_current
        type: f4
      - id: adcs_cubesense_tlm_p_sram_current
        type: f4
      - id: adcs_cubesense_tlm_p_cam_max_current
        type: f4
      - id: adcs_cubesense_tlm_p_sram_max_current
        type: f4
      - id: adcs_cubesense_tlm_p_cam_overcurrent
        type: b1
      - id: adcs_cubesense_tlm_p_sram_overcurrent
        type: b1
      - id: adcs_cubesense_tlm_p_cam_light_threshold
        type: b16
      - id: adcs_cubesense_tlm_p_cam_auto_adjust
        type: b1
      - id: adcs_cubesense_tlm_p_cam_exposure
        type: b16
      - id: adcs_cubesense_tlm_p_cam_agc
        type: b8
      - id: adcs_cubesense_tlm_p_cam_blue_gain
        type: b8
      - id: adcs_cubesense_tlm_p_cam_red_gain
        type: b8
  adcs_cubecomputer_tlm_packet:
    seq:
      - id: adcs_cubecomputer_tlm_p_selected_nodes_wheels
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_mag
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_fss
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_gyro
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_gnss
        type: b1
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_rwl0
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel0 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_rwl1
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel1 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_rwl2
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel2 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_mag0
        type: b3
        enum: adcs_power_state
        doc: MAG0 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_gyro0
        type: b3
        enum: adcs_power_state
        doc: GYRO power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_gyro1
        type: b3
        enum: adcs_power_state
        doc: GYR1 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_fss0
        type: b3
        enum: adcs_power_state
        doc: SUN0 power state
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_global_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_none_expected
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_none_discovered_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_expected_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_config_persist_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_error_code
        type: u4
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_mcu_current_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_primary_temp_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_red_temp_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_uart_bytes_recv
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_uart_error_flags
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_secs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_nsecs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_gnss_secs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_gnss_nsecs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_valid
        type: b1
    instances:
      adcs_cubecomputer_tlm_p_mag_mcu_temp:
        value: '((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_mcu_current:
        value: '((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_mcu_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_mcu_voltage:
        value: '((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_primary_temp:
        value: '((adcs_cubecomputer_tlm_p_mag_primary_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_primary_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_primary_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_primary_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_primary_temp_bits >> 23) & 255) - 127)) : (1.0 +
          (adcs_cubecomputer_tlm_p_mag_primary_temp_bits & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_primary_temp_bits
          >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_red_temp:
        value: '((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_red_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_red_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_red_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_pos_ecef_x:
        value: '((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_pos_ecef_y:
        value: '((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_pos_ecef_z:
        value: '((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_vel_ecef_x:
        value: '((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_vel_ecef_y:
        value: '((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_vel_ecef_z:
        value: '((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 23) & 255)))))'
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
      - id: telemetry_mission_settings_power_critical_entry_voltage_v_bits
        type: b32
        doc: Voltage (V) below which the FSM enters CRITICAL
      - id: telemetry_mission_settings_power_critical_exit_voltage_v_bits
        type: b32
        doc: Voltage (V) above which the FSM exits CRITICAL to LOW
      - id: telemetry_mission_settings_power_low_entry_voltage_v_bits
        type: b32
        doc: Voltage (V) below which the FSM enters LOW from NOMINAL
      - id: telemetry_mission_settings_power_low_exit_voltage_v_bits
        type: b32
        doc: Voltage (V) above which the FSM exits LOW to NOMINAL
      - id: telemetry_mission_settings_power_nominal_entry_voltage_v_bits
        type: b32
        doc: Voltage (V) below which the FSM enters NOMINAL from HIGH
      - id: telemetry_mission_settings_power_nominal_exit_voltage_v_bits
        type: b32
        doc: Voltage (V) above which the FSM exits NOMINAL to HIGH
      - id: telemetry_mission_settings_power_critical_gnss_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_critical_gnss_eth_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_critical_gnss_clk_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_critical_adcs_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_critical_payload_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_low_gnss_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_low_gnss_eth_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_low_gnss_clk_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_low_adcs_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_low_payload_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_nominal_gnss_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_nominal_gnss_eth_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_nominal_gnss_clk_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_nominal_adcs_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_nominal_payload_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_high_gnss_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_high_gnss_eth_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_high_gnss_clk_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_high_adcs_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_power_high_payload_policy
        type: b2
        enum: subsys_policy
      - id: telemetry_mission_settings_adcs_tlm_period_secs
        type: b16
        doc: ADCS telemetry fetching period (s)
      - id: telemetry_mission_settings_adcs_op_mode
        type: b8
        enum: adcs_op_mode
        doc: ADCS operational mode (MANUAL or AUTO)
      - id: telemetry_mission_settings_adcs_manual_ctrl_mode
        type: b8
        enum: adcs_ctrl_mode
        doc: ADCS control mode applied when in manual operation
      - id: telemetry_mission_settings_adcs_auto_ctrl_mode
        type: b8
        enum: adcs_ctrl_mode
        doc: ADCS target control mode applied when in auto operation
      - id: telemetry_mission_settings_adcs_commissioning_fss0_commissioned
        type: b1
        doc: Fine sun sensor 0 commissioned
      - id: telemetry_mission_settings_adcs_commissioning_css_commissioned
        type: b1
        doc: Coarse sun sensors commissioned
      - id: telemetry_mission_settings_adcs_commissioning_gnss_commissioned
        type: b1
        doc: GNSS commissioned for ADCS use
      - id: telemetry_mission_settings_adcs_commissioning_mag0_calibrated
        type: b1
        doc: Magnetometer 0 calibrated
      - id: telemetry_mission_settings_adcs_commissioning_wheels_mounting_verified
        type: b1
        doc: Reaction wheel mounting geometry verified
      - id: telemetry_mission_settings_adcs_commissioning_y_wheel_verified
        type: b1
        doc: Y-axis reaction wheel individually verified
      - id: telemetry_mission_settings_adcs_commissioning_torquers_mounting_verified
        type: b1
        doc: Magnetorquer mounting geometry verified
      - id: telemetry_mission_settings_adcs_commissioning_ekf_commissioned
        type: b1
        doc: Full EKF mode commissioned
    instances:
      telemetry_mission_settings_power_critical_entry_voltage_v:
        value: '((telemetry_mission_settings_power_critical_entry_voltage_v_bits >> 31) == 1 ? -1.0 : 1.0) * (((telemetry_mission_settings_power_critical_entry_voltage_v_bits
          >> 23) & 255) == 0 ? 0.0 : (((telemetry_mission_settings_power_critical_entry_voltage_v_bits >> 23) & 255) >= 127
          ? (1.0 + (telemetry_mission_settings_power_critical_entry_voltage_v_bits & 8388607) / 8388608.0) * (1 << (((telemetry_mission_settings_power_critical_entry_voltage_v_bits
          >> 23) & 255) - 127)) : (1.0 + (telemetry_mission_settings_power_critical_entry_voltage_v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((telemetry_mission_settings_power_critical_entry_voltage_v_bits >> 23) & 255)))))'
      telemetry_mission_settings_power_critical_exit_voltage_v:
        value: '((telemetry_mission_settings_power_critical_exit_voltage_v_bits >> 31) == 1 ? -1.0 : 1.0) * (((telemetry_mission_settings_power_critical_exit_voltage_v_bits
          >> 23) & 255) == 0 ? 0.0 : (((telemetry_mission_settings_power_critical_exit_voltage_v_bits >> 23) & 255) >= 127
          ? (1.0 + (telemetry_mission_settings_power_critical_exit_voltage_v_bits & 8388607) / 8388608.0) * (1 << (((telemetry_mission_settings_power_critical_exit_voltage_v_bits
          >> 23) & 255) - 127)) : (1.0 + (telemetry_mission_settings_power_critical_exit_voltage_v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((telemetry_mission_settings_power_critical_exit_voltage_v_bits >> 23) & 255)))))'
      telemetry_mission_settings_power_low_entry_voltage_v:
        value: '((telemetry_mission_settings_power_low_entry_voltage_v_bits >> 31) == 1 ? -1.0 : 1.0) * (((telemetry_mission_settings_power_low_entry_voltage_v_bits
          >> 23) & 255) == 0 ? 0.0 : (((telemetry_mission_settings_power_low_entry_voltage_v_bits >> 23) & 255) >= 127 ? (1.0
          + (telemetry_mission_settings_power_low_entry_voltage_v_bits & 8388607) / 8388608.0) * (1 << (((telemetry_mission_settings_power_low_entry_voltage_v_bits
          >> 23) & 255) - 127)) : (1.0 + (telemetry_mission_settings_power_low_entry_voltage_v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((telemetry_mission_settings_power_low_entry_voltage_v_bits >> 23) & 255)))))'
      telemetry_mission_settings_power_low_exit_voltage_v:
        value: '((telemetry_mission_settings_power_low_exit_voltage_v_bits >> 31) == 1 ? -1.0 : 1.0) * (((telemetry_mission_settings_power_low_exit_voltage_v_bits
          >> 23) & 255) == 0 ? 0.0 : (((telemetry_mission_settings_power_low_exit_voltage_v_bits >> 23) & 255) >= 127 ? (1.0
          + (telemetry_mission_settings_power_low_exit_voltage_v_bits & 8388607) / 8388608.0) * (1 << (((telemetry_mission_settings_power_low_exit_voltage_v_bits
          >> 23) & 255) - 127)) : (1.0 + (telemetry_mission_settings_power_low_exit_voltage_v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((telemetry_mission_settings_power_low_exit_voltage_v_bits >> 23) & 255)))))'
      telemetry_mission_settings_power_nominal_entry_voltage_v:
        value: '((telemetry_mission_settings_power_nominal_entry_voltage_v_bits >> 31) == 1 ? -1.0 : 1.0) * (((telemetry_mission_settings_power_nominal_entry_voltage_v_bits
          >> 23) & 255) == 0 ? 0.0 : (((telemetry_mission_settings_power_nominal_entry_voltage_v_bits >> 23) & 255) >= 127
          ? (1.0 + (telemetry_mission_settings_power_nominal_entry_voltage_v_bits & 8388607) / 8388608.0) * (1 << (((telemetry_mission_settings_power_nominal_entry_voltage_v_bits
          >> 23) & 255) - 127)) : (1.0 + (telemetry_mission_settings_power_nominal_entry_voltage_v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((telemetry_mission_settings_power_nominal_entry_voltage_v_bits >> 23) & 255)))))'
      telemetry_mission_settings_power_nominal_exit_voltage_v:
        value: '((telemetry_mission_settings_power_nominal_exit_voltage_v_bits >> 31) == 1 ? -1.0 : 1.0) * (((telemetry_mission_settings_power_nominal_exit_voltage_v_bits
          >> 23) & 255) == 0 ? 0.0 : (((telemetry_mission_settings_power_nominal_exit_voltage_v_bits >> 23) & 255) >= 127
          ? (1.0 + (telemetry_mission_settings_power_nominal_exit_voltage_v_bits & 8388607) / 8388608.0) * (1 << (((telemetry_mission_settings_power_nominal_exit_voltage_v_bits
          >> 23) & 255) - 127)) : (1.0 + (telemetry_mission_settings_power_nominal_exit_voltage_v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((telemetry_mission_settings_power_nominal_exit_voltage_v_bits >> 23) & 255)))))'
  adcs_wheels_tlm_packet:
    seq:
      - id: adcs_rwl_cal_tlm_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_rwl_cal_tlm_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_rwl_cal_tlm_torque_vec_x
        type: f4
        doc: RWL SBC torque vector X (Nm)
      - id: adcs_rwl_cal_tlm_torque_vec_y
        type: f4
        doc: RWL SBC torque vector Y (Nm)
      - id: adcs_rwl_cal_tlm_torque_vec_z
        type: f4
        doc: RWL SBC torque vector Z (Nm)
      - id: adcs_rwl_cal_tlm_mom_vec_x
        type: f4
        doc: RWL SBC momentum vector X (Nms)
      - id: adcs_rwl_cal_tlm_mom_vec_y
        type: f4
        doc: RWL SBC momentum vector Y (Nms)
      - id: adcs_rwl_cal_tlm_mom_vec_z
        type: f4
        doc: RWL SBC momentum vector Z (Nms)
      - id: adcs_rwl_cal_tlm_is_valid
        type: b1
        doc: RWL valid flag
      - id: adcs_wheel_x_tlm_p_health_mcu_temp_bits
        type: b32
        doc: MCU temperature (C)
      - id: adcs_wheel_x_tlm_p_health_mcu_current_bits
        type: b32
        doc: MCU current (A)
      - id: adcs_wheel_x_tlm_p_health_bat_voltage_bits
        type: b32
        doc: Battery supply voltage (V)
      - id: adcs_wheel_x_tlm_p_health_bat_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_x_tlm_p_tlm_speed_bits
        type: b32
        doc: Wheel speed (RPM)
      - id: adcs_wheel_x_tlm_p_tlm_speed_backup_bits
        type: b32
        doc: Wheel backup speed (RPM)
      - id: adcs_wheel_x_tlm_p_tlm_speed_ref_bits
        type: b32
        doc: Wheel reference speed (RPM)
      - id: adcs_wheel_x_tlm_p_tlm_battery_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_x_tlm_p_tlm_position_raw
        type: b32
        doc: Wheel position (rotations)
      - id: adcs_wheel_x_tlm_p_tlm_distance_ref_raw
        type: b32
        doc: Wheel distance set point (rotations)
      - id: adcs_wheel_x_tlm_p_tlm_torque_bits
        type: b32
        doc: Wheel torque (Nm)
      - id: adcs_wheel_x_tlm_p_tlm_coil_current_bits
        type: b32
        doc: Current applied to motor coils (A)
      - id: adcs_wheel_x_tlm_p_tlm_stator_temp_bits
        type: b32
        doc: Temperature of stator (C)
      - id: adcs_wheel_x_tlm_p_tlm_ctrl_mode
        type: b2
        enum: adcs_reaction_wheel_mode
        doc: Control mode
      - id: adcs_wheel_x_tlm_p_tlm_data_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel data error state
      - id: adcs_wheel_x_tlm_p_tlm_pos_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel position data error state
      - id: adcs_wheel_x_tlm_p_tlm_torque_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel torque data error state
      - id: adcs_wheel_y_tlm_p_health_mcu_temp_bits
        type: b32
        doc: MCU temperature (C)
      - id: adcs_wheel_y_tlm_p_health_mcu_current_bits
        type: b32
        doc: MCU current (A)
      - id: adcs_wheel_y_tlm_p_health_bat_voltage_bits
        type: b32
        doc: Battery supply voltage (V)
      - id: adcs_wheel_y_tlm_p_health_bat_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_y_tlm_p_tlm_speed_bits
        type: b32
        doc: Wheel speed (RPM)
      - id: adcs_wheel_y_tlm_p_tlm_speed_backup_bits
        type: b32
        doc: Wheel backup speed (RPM)
      - id: adcs_wheel_y_tlm_p_tlm_speed_ref_bits
        type: b32
        doc: Wheel reference speed (RPM)
      - id: adcs_wheel_y_tlm_p_tlm_battery_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_y_tlm_p_tlm_position_raw
        type: b32
        doc: Wheel position (rotations)
      - id: adcs_wheel_y_tlm_p_tlm_distance_ref_raw
        type: b32
        doc: Wheel distance set point (rotations)
      - id: adcs_wheel_y_tlm_p_tlm_torque_bits
        type: b32
        doc: Wheel torque (Nm)
      - id: adcs_wheel_y_tlm_p_tlm_coil_current_bits
        type: b32
        doc: Current applied to motor coils (A)
      - id: adcs_wheel_y_tlm_p_tlm_stator_temp_bits
        type: b32
        doc: Temperature of stator (C)
      - id: adcs_wheel_y_tlm_p_tlm_ctrl_mode
        type: b2
        enum: adcs_reaction_wheel_mode
        doc: Control mode
      - id: adcs_wheel_y_tlm_p_tlm_data_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel data error state
      - id: adcs_wheel_y_tlm_p_tlm_pos_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel position data error state
      - id: adcs_wheel_y_tlm_p_tlm_torque_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel torque data error state
      - id: adcs_wheel_z_tlm_p_health_mcu_temp_bits
        type: b32
        doc: MCU temperature (C)
      - id: adcs_wheel_z_tlm_p_health_mcu_current_bits
        type: b32
        doc: MCU current (A)
      - id: adcs_wheel_z_tlm_p_health_bat_voltage_bits
        type: b32
        doc: Battery supply voltage (V)
      - id: adcs_wheel_z_tlm_p_health_bat_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_z_tlm_p_tlm_speed_bits
        type: b32
        doc: Wheel speed (RPM)
      - id: adcs_wheel_z_tlm_p_tlm_speed_backup_bits
        type: b32
        doc: Wheel backup speed (RPM)
      - id: adcs_wheel_z_tlm_p_tlm_speed_ref_bits
        type: b32
        doc: Wheel reference speed (RPM)
      - id: adcs_wheel_z_tlm_p_tlm_battery_current_bits
        type: b32
        doc: Battery current (A)
      - id: adcs_wheel_z_tlm_p_tlm_position_raw
        type: b32
        doc: Wheel position (rotations)
      - id: adcs_wheel_z_tlm_p_tlm_distance_ref_raw
        type: b32
        doc: Wheel distance set point (rotations)
      - id: adcs_wheel_z_tlm_p_tlm_torque_bits
        type: b32
        doc: Wheel torque (Nm)
      - id: adcs_wheel_z_tlm_p_tlm_coil_current_bits
        type: b32
        doc: Current applied to motor coils (A)
      - id: adcs_wheel_z_tlm_p_tlm_stator_temp_bits
        type: b32
        doc: Temperature of stator (C)
      - id: adcs_wheel_z_tlm_p_tlm_ctrl_mode
        type: b2
        enum: adcs_reaction_wheel_mode
        doc: Control mode
      - id: adcs_wheel_z_tlm_p_tlm_data_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel data error state
      - id: adcs_wheel_z_tlm_p_tlm_pos_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel position data error state
      - id: adcs_wheel_z_tlm_p_tlm_torque_error_state
        type: b3
        enum: adcs_reaction_wheel_error_state
        doc: Wheel torque data error state
    instances:
      adcs_wheel_x_tlm_p_health_mcu_temp:
        value: '((adcs_wheel_x_tlm_p_health_mcu_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_health_mcu_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_health_mcu_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_health_mcu_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_health_mcu_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_health_mcu_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_health_mcu_temp_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_health_mcu_current:
        value: '((adcs_wheel_x_tlm_p_health_mcu_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_health_mcu_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_health_mcu_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_health_mcu_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_health_mcu_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_health_mcu_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_health_mcu_current_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_health_bat_voltage:
        value: '((adcs_wheel_x_tlm_p_health_bat_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_health_bat_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_health_bat_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_health_bat_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_health_bat_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_health_bat_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_health_bat_voltage_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_health_bat_current:
        value: '((adcs_wheel_x_tlm_p_health_bat_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_health_bat_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_health_bat_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_health_bat_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_health_bat_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_health_bat_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_health_bat_current_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_tlm_speed:
        value: '((adcs_wheel_x_tlm_p_tlm_speed_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_tlm_speed_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_tlm_speed_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_tlm_speed_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_tlm_speed_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_tlm_speed_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_tlm_speed_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_tlm_speed_backup:
        value: '((adcs_wheel_x_tlm_p_tlm_speed_backup_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_tlm_speed_backup_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_tlm_speed_backup_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_tlm_speed_backup_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_tlm_speed_backup_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_tlm_speed_backup_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_tlm_speed_backup_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_tlm_speed_ref:
        value: '((adcs_wheel_x_tlm_p_tlm_speed_ref_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_tlm_speed_ref_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_tlm_speed_ref_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_tlm_speed_ref_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_tlm_speed_ref_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_tlm_speed_ref_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_tlm_speed_ref_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_tlm_battery_current:
        value: '((adcs_wheel_x_tlm_p_tlm_battery_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_tlm_battery_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_tlm_battery_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_tlm_battery_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_tlm_battery_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_tlm_battery_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_tlm_battery_current_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_tlm_position:
        value: 'adcs_wheel_x_tlm_p_tlm_position_raw >= 2147483648 ? adcs_wheel_x_tlm_p_tlm_position_raw - 4294967296 : adcs_wheel_x_tlm_p_tlm_position_raw'
      adcs_wheel_x_tlm_p_tlm_distance_ref:
        value: 'adcs_wheel_x_tlm_p_tlm_distance_ref_raw >= 2147483648 ? adcs_wheel_x_tlm_p_tlm_distance_ref_raw - 4294967296
          : adcs_wheel_x_tlm_p_tlm_distance_ref_raw'
      adcs_wheel_x_tlm_p_tlm_torque:
        value: '((adcs_wheel_x_tlm_p_tlm_torque_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_tlm_torque_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_tlm_torque_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_tlm_torque_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_tlm_torque_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_tlm_torque_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_tlm_torque_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_tlm_coil_current:
        value: '((adcs_wheel_x_tlm_p_tlm_coil_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_tlm_coil_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_tlm_coil_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_tlm_coil_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_tlm_coil_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_tlm_coil_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_tlm_coil_current_bits >> 23) & 255)))))'
      adcs_wheel_x_tlm_p_tlm_stator_temp:
        value: '((adcs_wheel_x_tlm_p_tlm_stator_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_x_tlm_p_tlm_stator_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_x_tlm_p_tlm_stator_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_x_tlm_p_tlm_stator_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_x_tlm_p_tlm_stator_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_x_tlm_p_tlm_stator_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_x_tlm_p_tlm_stator_temp_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_health_mcu_temp:
        value: '((adcs_wheel_y_tlm_p_health_mcu_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_health_mcu_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_health_mcu_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_health_mcu_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_health_mcu_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_health_mcu_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_health_mcu_temp_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_health_mcu_current:
        value: '((adcs_wheel_y_tlm_p_health_mcu_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_health_mcu_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_health_mcu_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_health_mcu_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_health_mcu_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_health_mcu_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_health_mcu_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_health_bat_voltage:
        value: '((adcs_wheel_y_tlm_p_health_bat_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_health_bat_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_health_bat_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_health_bat_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_health_bat_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_health_bat_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_health_bat_voltage_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_health_bat_current:
        value: '((adcs_wheel_y_tlm_p_health_bat_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_health_bat_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_health_bat_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_health_bat_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_health_bat_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_health_bat_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_health_bat_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_tlm_speed:
        value: '((adcs_wheel_y_tlm_p_tlm_speed_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_tlm_speed_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_tlm_speed_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_tlm_speed_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_tlm_speed_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_tlm_speed_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_tlm_speed_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_tlm_speed_backup:
        value: '((adcs_wheel_y_tlm_p_tlm_speed_backup_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_tlm_speed_backup_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_tlm_speed_backup_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_tlm_speed_backup_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_tlm_speed_backup_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_tlm_speed_backup_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_tlm_speed_backup_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_tlm_speed_ref:
        value: '((adcs_wheel_y_tlm_p_tlm_speed_ref_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_tlm_speed_ref_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_tlm_speed_ref_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_tlm_speed_ref_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_tlm_speed_ref_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_tlm_speed_ref_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_tlm_speed_ref_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_tlm_battery_current:
        value: '((adcs_wheel_y_tlm_p_tlm_battery_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_tlm_battery_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_tlm_battery_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_tlm_battery_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_tlm_battery_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_tlm_battery_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_tlm_battery_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_tlm_position:
        value: 'adcs_wheel_y_tlm_p_tlm_position_raw >= 2147483648 ? adcs_wheel_y_tlm_p_tlm_position_raw - 4294967296 : adcs_wheel_y_tlm_p_tlm_position_raw'
      adcs_wheel_y_tlm_p_tlm_distance_ref:
        value: 'adcs_wheel_y_tlm_p_tlm_distance_ref_raw >= 2147483648 ? adcs_wheel_y_tlm_p_tlm_distance_ref_raw - 4294967296
          : adcs_wheel_y_tlm_p_tlm_distance_ref_raw'
      adcs_wheel_y_tlm_p_tlm_torque:
        value: '((adcs_wheel_y_tlm_p_tlm_torque_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_tlm_torque_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_tlm_torque_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_tlm_torque_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_tlm_torque_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_tlm_torque_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_tlm_torque_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_tlm_coil_current:
        value: '((adcs_wheel_y_tlm_p_tlm_coil_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_tlm_coil_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_tlm_coil_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_tlm_coil_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_tlm_coil_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_tlm_coil_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_tlm_coil_current_bits >> 23) & 255)))))'
      adcs_wheel_y_tlm_p_tlm_stator_temp:
        value: '((adcs_wheel_y_tlm_p_tlm_stator_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_y_tlm_p_tlm_stator_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_y_tlm_p_tlm_stator_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_y_tlm_p_tlm_stator_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_y_tlm_p_tlm_stator_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_y_tlm_p_tlm_stator_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_y_tlm_p_tlm_stator_temp_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_health_mcu_temp:
        value: '((adcs_wheel_z_tlm_p_health_mcu_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_health_mcu_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_health_mcu_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_health_mcu_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_health_mcu_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_health_mcu_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_health_mcu_temp_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_health_mcu_current:
        value: '((adcs_wheel_z_tlm_p_health_mcu_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_health_mcu_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_health_mcu_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_health_mcu_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_health_mcu_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_health_mcu_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_health_mcu_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_health_bat_voltage:
        value: '((adcs_wheel_z_tlm_p_health_bat_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_health_bat_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_health_bat_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_health_bat_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_health_bat_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_health_bat_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_health_bat_voltage_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_health_bat_current:
        value: '((adcs_wheel_z_tlm_p_health_bat_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_health_bat_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_health_bat_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_health_bat_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_health_bat_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_health_bat_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_health_bat_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_tlm_speed:
        value: '((adcs_wheel_z_tlm_p_tlm_speed_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_tlm_speed_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_tlm_speed_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_tlm_speed_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_tlm_speed_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_tlm_speed_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_tlm_speed_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_tlm_speed_backup:
        value: '((adcs_wheel_z_tlm_p_tlm_speed_backup_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_tlm_speed_backup_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_tlm_speed_backup_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_tlm_speed_backup_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_tlm_speed_backup_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_tlm_speed_backup_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_tlm_speed_backup_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_tlm_speed_ref:
        value: '((adcs_wheel_z_tlm_p_tlm_speed_ref_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_tlm_speed_ref_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_tlm_speed_ref_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_tlm_speed_ref_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_tlm_speed_ref_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_tlm_speed_ref_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_tlm_speed_ref_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_tlm_battery_current:
        value: '((adcs_wheel_z_tlm_p_tlm_battery_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_tlm_battery_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_tlm_battery_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_tlm_battery_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_tlm_battery_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_tlm_battery_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_tlm_battery_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_tlm_position:
        value: 'adcs_wheel_z_tlm_p_tlm_position_raw >= 2147483648 ? adcs_wheel_z_tlm_p_tlm_position_raw - 4294967296 : adcs_wheel_z_tlm_p_tlm_position_raw'
      adcs_wheel_z_tlm_p_tlm_distance_ref:
        value: 'adcs_wheel_z_tlm_p_tlm_distance_ref_raw >= 2147483648 ? adcs_wheel_z_tlm_p_tlm_distance_ref_raw - 4294967296
          : adcs_wheel_z_tlm_p_tlm_distance_ref_raw'
      adcs_wheel_z_tlm_p_tlm_torque:
        value: '((adcs_wheel_z_tlm_p_tlm_torque_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_tlm_torque_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_tlm_torque_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_tlm_torque_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_tlm_torque_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_tlm_torque_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_tlm_torque_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_tlm_coil_current:
        value: '((adcs_wheel_z_tlm_p_tlm_coil_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_tlm_coil_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_tlm_coil_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_tlm_coil_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_tlm_coil_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_tlm_coil_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_tlm_coil_current_bits >> 23) & 255)))))'
      adcs_wheel_z_tlm_p_tlm_stator_temp:
        value: '((adcs_wheel_z_tlm_p_tlm_stator_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_wheel_z_tlm_p_tlm_stator_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_wheel_z_tlm_p_tlm_stator_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_wheel_z_tlm_p_tlm_stator_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_wheel_z_tlm_p_tlm_stator_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_wheel_z_tlm_p_tlm_stator_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_wheel_z_tlm_p_tlm_stator_temp_bits >> 23) & 255)))))'
  antenna_status_packet:
    seq:
      - id: antenna_uhf_state
        type: b1
  power_tlm_packet:
    seq:
      - id: power_tlm_status
        type: u1
        enum: power_status
        doc: Power FSM state
      - id: power_tlm_charging
        type: u1
        enum: power_charging_state
        doc: Battery charging direction
      - id: power_tlm_vbat
        type: f4
        doc: Battery output voltage (V)
      - id: power_tlm_vpcm3v3
        type: f4
        doc: 3V3 bus voltage (V)
      - id: power_tlm_ipcm3v3
        type: f4
        doc: 3v3 bus current (A)
      - id: power_tlm_vpcm5v
        type: f4
        doc: 5V bus voltage (V)
      - id: power_tlm_ipcm5v
        type: f4
        doc: 5V bus current (A)
      - id: power_tlm_vpcm12v
        type: f4
        doc: 12V bus voltage (V)
      - id: power_tlm_ipcm12v
        type: f4
        doc: 12V bus current (A)
      - id: power_tlm_vbcr7
        type: f4
        doc: BCR7 input voltage (V)
      - id: power_tlm_ibcr7
        type: f4
        doc: BCR7 input current SA7A (A)
      - id: power_tlm_vbcr6
        type: f4
        doc: BCR6 input voltage (V)
      - id: power_tlm_ibcr6
        type: f4
        doc: BCR6 input current SA6A (A)
      - id: power_tlm_vbcr1
        type: f4
        doc: BCR1 input voltage (V)
      - id: power_tlm_ibcr1
        type: f4
        doc: BCR1 input current SA1A (A)
      - id: power_tlm_vbcr4
        type: f4
        doc: BCR4 input voltage (V)
      - id: power_tlm_ibcr4
        type: f4
        doc: BCR4 input current SA4A (A)
      - id: power_tlm_vbcr5
        type: f4
        doc: BCR5 input voltage (V)
      - id: power_tlm_ibcr5
        type: f4
        doc: BCR5 input current SA5A (A)
      - id: power_tlm_vbcr3
        type: f4
        doc: BCR3 input voltage (V)
      - id: power_tlm_ibcr3
        type: f4
        doc: BCR3 input current SA3A (A)
      - id: power_tlm_vbcr2
        type: f4
        doc: BCR2 input voltage (V)
      - id: power_tlm_ibcr2
        type: f4
        doc: BCR2 input current SA2A (A)
      - id: power_tlm_v_obc
        type: f4
        doc: OBC switch (SW3/SW4) output voltage (V)
      - id: power_tlm_i_obc
        type: f4
        doc: OBC switch (SW3/SW4) output current (A)
      - id: power_tlm_v_gnss
        type: f4
        doc: GNSS switch (SW7) output voltage (V)
      - id: power_tlm_i_gnss
        type: f4
        doc: GNSS switch (SW7) output current (A)
      - id: power_tlm_v_gnss_eth
        type: f4
        doc: GNSS ETH switch (SW8) output voltage (V)
      - id: power_tlm_i_gnss_eth
        type: f4
        doc: GNSS ETH switch (SW8) output current (A)
      - id: power_tlm_v_gnss_clk
        type: f4
        doc: GNSS clock tree switch (SW9) output voltage (V)
      - id: power_tlm_i_gnss_clk
        type: f4
        doc: GNSS clock tree switch (SW9) output current (A)
      - id: power_tlm_v_adcs
        type: f4
        doc: ADCS switch (SW10) output voltage (V)
      - id: power_tlm_i_adcs
        type: f4
        doc: ADCS switch (SW10) output current (A)
      - id: power_tlm_v_payload
        type: f4
        doc: Payload switch (SW3/SW4) output voltage (V)
      - id: power_tlm_i_payload
        type: f4
        doc: Payload switch (SW3/SW4) output current (A)
      - id: power_tlm_v_tcc_ant_dep
        type: f4
        doc: TCC antenna deploy switch (SW5) output voltage (V)
      - id: power_tlm_i_tcc_ant_dep
        type: f4
        doc: TCC antenna deploy switch (SW5) output current (A)
      - id: power_tlm_v_payload_ant_dep
        type: f4
        doc: Payload antenna deploy switch (SW6) output voltage (V)
      - id: power_tlm_i_payload_ant_dep
        type: f4
        doc: Payload antenna deploy switch (SW6) output current (A)
  adcs_fss0_tlm_packet:
    seq:
      - id: adcs_fss0_tlm_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_fss0_tlm_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_fss0_tlm_alpha
        type: f8
        doc: Raw alpha angle (deg)
      - id: adcs_fss0_tlm_beta
        type: f8
        doc: Raw beta angle (deg)
      - id: adcs_fss0_tlm_capture_result
        type: b3
        enum: fss_capture_result
        doc: Image capture status
      - id: adcs_fss0_tlm_detection_result
        type: b3
        enum: fss_detect_result
        doc: Sun detection status
      - id: adcs_fss0_tlm_is_valid
        type: b1
        doc: Raw telemetry valid flag
      - id: adcs_fss0_tlm_cal_vec_x_bits
        type: b64
        doc: Calibrated sun unit vector X
      - id: adcs_fss0_tlm_cal_vec_y_bits
        type: b64
        doc: Calibrated sun unit vector Y
      - id: adcs_fss0_tlm_cal_vec_z_bits
        type: b64
        doc: Calibrated sun unit vector Z
      - id: adcs_fss0_tlm_is_best
        type: b1
        doc: Best sensor for estimators flag
      - id: adcs_fss0_tlm_mcu_temp
        type: f4
        doc: MCU temperature (C)
      - id: adcs_fss0_tlm_mcu_current
        type: f4
        doc: MCU current (A)
      - id: adcs_fss0_tlm_mcu_voltage
        type: f4
        doc: MCU supply voltage (V)
      - id: adcs_fss0_tlm_cam_current
        type: f4
        doc: Camera current (A)
      - id: adcs_fss0_tlm_sram_current
        type: f4
        doc: SRAM current (A)
      - id: adcs_fss0_tlm_overcurrent_cam
        type: b1
        doc: Camera overcurrent detected
      - id: adcs_fss0_tlm_overcurrent_sram
        type: b1
        doc: SRAM overcurrent detected
      - id: adcs_fss0_tlm_cam_cnf_threshold
        type: b16
        doc: Light detection threshold
      - id: adcs_fss0_tlm_cam_cnf_auto_adjust
        type: b1
        doc: Auto-adjust enable flag
      - id: adcs_fss0_tlm_cam_cnf_exposure
        type: b16
        doc: Exposure value
      - id: adcs_fss0_tlm_cam_cnf_agc
        type: b8
        doc: AGC value
      - id: adcs_fss0_tlm_cam_cnf_blue_gain
        type: b8
        doc: Blue channel gain
      - id: adcs_fss0_tlm_cam_cnf_red_gain
        type: b8
        doc: Red channel gain
    instances:
      adcs_fss0_tlm_cal_vec_x:
        value: '((adcs_fss0_tlm_cal_vec_x_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_fss0_tlm_cal_vec_x_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_fss0_tlm_cal_vec_x_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047)))))'
      adcs_fss0_tlm_cal_vec_y:
        value: '((adcs_fss0_tlm_cal_vec_y_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_fss0_tlm_cal_vec_y_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_fss0_tlm_cal_vec_y_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047)))))'
      adcs_fss0_tlm_cal_vec_z:
        value: '((adcs_fss0_tlm_cal_vec_z_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_fss0_tlm_cal_vec_z_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_fss0_tlm_cal_vec_z_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047)))))'
  adcs_mag0_tlm_packet:
    seq:
      - id: adcs_mag0_tlm_cal_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_mag0_tlm_cal_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_mag0_tlm_cal_vec_x
        type: f8
        doc: Calibrated magnetic field vector X (uT)
      - id: adcs_mag0_tlm_cal_vec_y
        type: f8
        doc: Calibrated magnetic field vector Y (uT)
      - id: adcs_mag0_tlm_cal_vec_z
        type: f8
        doc: Calibrated magnetic field vector Z (uT)
      - id: adcs_mag0_tlm_cal_is_valid
        type: b1
        doc: Calibrated measurement valid flag
      - id: adcs_mag0_tlm_cal_is_best
        type: b1
        doc: Best sensor for estimators flag
      - id: adcs_mag0_tlm_raw_secs
        type: b32
        doc: Timestamp integer seconds
      - id: adcs_mag0_tlm_raw_nsecs
        type: b32
        doc: Timestamp nanoseconds fraction
      - id: adcs_mag0_tlm_raw_vec_x_bits
        type: b64
        doc: Raw magnetic field vector X (uT)
      - id: adcs_mag0_tlm_raw_vec_y_bits
        type: b64
        doc: Raw magnetic field vector Y (uT)
      - id: adcs_mag0_tlm_raw_vec_z_bits
        type: b64
        doc: Raw magnetic field vector Z (uT)
      - id: adcs_mag0_tlm_raw_is_valid
        type: b1
        doc: Raw measurement valid flag
      - id: adcs_mag0_tlm_health_mcu_temp_bits
        type: b64
        doc: MCU temperature (C)
      - id: adcs_mag0_tlm_health_mcu_current_bits
        type: b64
        doc: MCU current (A)
      - id: adcs_mag0_tlm_health_mcu_voltage_bits
        type: b32
        doc: MCU supply voltage (V)
      - id: adcs_mag0_tlm_health_primary_temp_bits
        type: b64
        doc: Primary detector temperature (C)
      - id: adcs_mag0_tlm_health_red_temp_bits
        type: b64
        doc: Redundant detector temperature (C)
    instances:
      adcs_mag0_tlm_raw_vec_x:
        value: '((adcs_mag0_tlm_raw_vec_x_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_raw_vec_x_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_mag0_tlm_raw_vec_x_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047)))))'
      adcs_mag0_tlm_raw_vec_y:
        value: '((adcs_mag0_tlm_raw_vec_y_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_raw_vec_y_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_mag0_tlm_raw_vec_y_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047)))))'
      adcs_mag0_tlm_raw_vec_z:
        value: '((adcs_mag0_tlm_raw_vec_z_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_raw_vec_z_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_mag0_tlm_raw_vec_z_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047)))))'
      adcs_mag0_tlm_health_mcu_temp:
        value: '((adcs_mag0_tlm_health_mcu_temp_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_mcu_temp_bits >>
          52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_mcu_temp_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_mcu_temp_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_mcu_temp_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_mcu_temp_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_mcu_temp_bits
          >> 52) & 2047)))))'
      adcs_mag0_tlm_health_mcu_current:
        value: '((adcs_mag0_tlm_health_mcu_current_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_mcu_current_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_mcu_current_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_mcu_current_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_mcu_current_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_mcu_current_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_mcu_current_bits
          >> 52) & 2047)))))'
      adcs_mag0_tlm_health_mcu_voltage:
        value: '((adcs_mag0_tlm_health_mcu_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_mcu_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_mag0_tlm_health_mcu_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_mag0_tlm_health_mcu_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_mag0_tlm_health_mcu_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_mag0_tlm_health_mcu_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_mag0_tlm_health_mcu_voltage_bits >> 23) & 255)))))'
      adcs_mag0_tlm_health_primary_temp:
        value: '((adcs_mag0_tlm_health_primary_temp_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_primary_temp_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_primary_temp_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_primary_temp_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_primary_temp_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_primary_temp_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_primary_temp_bits
          >> 52) & 2047)))))'
      adcs_mag0_tlm_health_red_temp:
        value: '((adcs_mag0_tlm_health_red_temp_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_red_temp_bits >>
          52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_red_temp_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_red_temp_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_red_temp_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_red_temp_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_red_temp_bits
          >> 52) & 2047)))))'
  adcs_gyros_tlm_packet:
    seq:
      - id: adcs_gyro0_tlm_raw_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_gyro0_tlm_raw_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_gyro0_tlm_raw_gyro0_rate_x
        type: f4
        doc: GYR0 raw angular rate X (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro0_rate_y
        type: f4
        doc: GYR0 raw angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro0_rate_z
        type: f4
        doc: GYR0 raw angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro1_rate_x
        type: f4
        doc: GYR1 raw angular rate X (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro1_rate_y
        type: f4
        doc: GYR1 raw angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro1_rate_z
        type: f4
        doc: GYR1 raw angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro0_is_valid
        type: b1
        doc: GYR0 raw measurement valid flag
      - id: adcs_gyro0_tlm_raw_gyro1_is_valid
        type: b1
        doc: GYR1 raw measurement valid flag
      - id: adcs_gyro0_tlm_cal_secs
        type: b32
        doc: Timestamp integer seconds
      - id: adcs_gyro0_tlm_cal_nsecs
        type: b32
        doc: Timestamp nanoseconds fraction
      - id: adcs_gyro0_tlm_cal_gyro0_rate_x_bits
        type: b32
        doc: GYR0 calibrated angular rate X (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro0_rate_y_bits
        type: b32
        doc: GYR0 calibrated angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro0_rate_z_bits
        type: b32
        doc: GYR0 calibrated angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro1_rate_x_bits
        type: b32
        doc: GYR1 calibrated angular rate X (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro1_rate_y_bits
        type: b32
        doc: GYR1 calibrated angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro1_rate_z_bits
        type: b32
        doc: GYR1 calibrated angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro0_is_valid
        type: b1
        doc: GYR0 calibrated measurement valid flag
      - id: adcs_gyro0_tlm_cal_gyro1_is_valid
        type: b1
        doc: GYR1 calibrated measurement valid flag
    instances:
      adcs_gyro0_tlm_cal_gyro0_rate_x:
        value: '((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro0_rate_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro0_rate_y:
        value: '((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro0_rate_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro0_rate_z:
        value: '((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro0_rate_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro1_rate_x:
        value: '((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro1_rate_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro1_rate_y:
        value: '((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro1_rate_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro1_rate_z:
        value: '((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro1_rate_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 23) & 255)))))'
  adcs_config_tlm_packet:
    seq:
      - id: adcs_config_tlm_controller_default_mode
        type: u1
        enum: adcs_con_mode
        doc: Default control mode
      - id: adcs_config_tlm_controller_kd
        type: f4
        doc: Detumbling damping gain
      - id: adcs_config_tlm_controller_kdsun
        type: f4
        doc: Sun-spin control gain KDsun
      - id: adcs_config_tlm_controller_kdecl
        type: f4
        doc: Sun-spin control gain KDecl
      - id: adcs_config_tlm_controller_ks
        type: f4
        doc: Detumbling spin gain
      - id: adcs_config_tlm_controller_kdf
        type: f4
        doc: Fast B-dot detumbling gain
      - id: adcs_config_tlm_controller_kn
        type: f4
        doc: Y-momentum nutation damping gain
      - id: adcs_config_tlm_controller_kq
        type: f4
        doc: Y-momentum nutation quaternion gain
      - id: adcs_config_tlm_controller_kqx
        type: f4
        doc: X-axis GG nutation quaternion gain
      - id: adcs_config_tlm_controller_kqy
        type: f4
        doc: Y-axis GG nutation quaternion gain
      - id: adcs_config_tlm_controller_kqz
        type: f4
        doc: Z-axis GG nutation quaternion gain
      - id: adcs_config_tlm_controller_kh
        type: f4
        doc: Wheel momentum dumping gain
      - id: adcs_config_tlm_controller_kp1
        type: f4
        doc: Y-momentum proportional gain
      - id: adcs_config_tlm_controller_kd1
        type: f4
        doc: Y-momentum derivative gain
      - id: adcs_config_tlm_controller_kp2
        type: f4
        doc: RWheel proportional gain
      - id: adcs_config_tlm_controller_kd2
        type: f4
        doc: RWheel derivative gain
      - id: adcs_config_tlm_controller_kp3
        type: f4
        doc: Tracking proportional gain
      - id: adcs_config_tlm_controller_kd3
        type: f4
        doc: Tracking derivative gain
      - id: adcs_config_tlm_controller_ki3
        type: f4
        doc: Tracking integral gain
      - id: adcs_config_tlm_controller_wy_ref
        type: f4
        doc: Reference spin rate (deg/s)
      - id: adcs_config_tlm_controller_h_ref
        type: f4
        doc: Reference wheel momentum (Nms)
      - id: adcs_config_tlm_controller_hy_bias
        type: f4
        doc: Y-wheel bias momentum (Nms)
      - id: adcs_config_tlm_controller_w_sun_yaw_ref
        type: f4
        doc: Sun-yaw spin reference rate (deg/s)
      - id: adcs_config_tlm_controller_sun_keepout_ang
        type: f4
        doc: Sun keep-out angle (deg)
      - id: adcs_config_tlm_controller_roll_limit
        type: f4
        doc: Roll limit angle (deg)
      - id: adcs_config_tlm_controller_yaw_compensate
        type: b1
        doc: Yaw compensation for Earth rotation
      - id: adcs_config_tlm_controller_sun_track_ecl_en
        type: b1
        doc: Sun tracking during eclipse enabled
      - id: adcs_config_tlm_controller_sun_avoid_en
        type: b1
        doc: Sun avoidance enabled
      - id: adcs_config_tlm_estimator_main_default
        type: b8
        enum: adcs_est_mode
        doc: Default main estimator mode
      - id: adcs_config_tlm_estimator_backup_default
        type: b8
        enum: adcs_est_mode
        doc: Default backup estimator mode
      - id: adcs_config_tlm_estimator_mag_r_bits
        type: b32
        doc: Magnetometer measurement noise
      - id: adcs_config_tlm_estimator_css_r_bits
        type: b32
        doc: Coarse sun sensor measurement noise
      - id: adcs_config_tlm_estimator_fss_r_bits
        type: b32
        doc: Fine sun sensor measurement noise
      - id: adcs_config_tlm_estimator_hss_r_bits
        type: b32
        doc: Horizon sensor measurement noise
      - id: adcs_config_tlm_estimator_str_r_bits
        type: b32
        doc: Star tracker measurement noise
      - id: adcs_config_tlm_estimator_rkf_q_bits
        type: b32
        doc: Magnetometer RKF system noise
      - id: adcs_config_tlm_estimator_ekf_q_bits
        type: b32
        doc: EKF system noise
      - id: adcs_config_tlm_estimator_nut_deps_bits
        type: b32
        doc: Polar nutation epsilon correction (rad)
      - id: adcs_config_tlm_estimator_nut_dpsi_bits
        type: b32
        doc: Polar nutation psi correction (rad)
      - id: adcs_config_tlm_estimator_ekf_use_fss
        type: b1
        doc: Use FSS measurements in EKF
      - id: adcs_config_tlm_estimator_ekf_use_css
        type: b1
        doc: Use CSS measurements in EKF
      - id: adcs_config_tlm_estimator_ekf_use_hss
        type: b1
        doc: Use HSS measurements in EKF
      - id: adcs_config_tlm_estimator_ekf_use_str
        type: b1
        doc: Use STR measurements in EKF
      - id: adcs_config_tlm_estimator_triad_vec1
        type: b2
        enum: adcs_vec_select
        doc: TRIAD reference vector 1 selection
      - id: adcs_config_tlm_estimator_triad_vec2
        type: b2
        enum: adcs_vec_select
        doc: TRIAD reference vector 2 selection
      - id: adcs_config_tlm_satellite_ixx_bits
        type: b32
        doc: Moment of inertia Ixx (kg m^2)
      - id: adcs_config_tlm_satellite_iyy_bits
        type: b32
        doc: Moment of inertia Iyy (kg m^2)
      - id: adcs_config_tlm_satellite_izz_bits
        type: b32
        doc: Moment of inertia Izz (kg m^2)
      - id: adcs_config_tlm_satellite_ixy_bits
        type: b32
        doc: Product of inertia Ixy (kg m^2)
      - id: adcs_config_tlm_satellite_ixz_bits
        type: b32
        doc: Product of inertia Ixz (kg m^2)
      - id: adcs_config_tlm_satellite_iyz_bits
        type: b32
        doc: Product of inertia Iyz (kg m^2)
      - id: adcs_config_tlm_satellite_sun_point_body_x_bits
        type: b64
        doc: Sun-pointing body vector X
      - id: adcs_config_tlm_satellite_sun_point_body_y_bits
        type: b64
        doc: Sun-pointing body vector Y
      - id: adcs_config_tlm_satellite_sun_point_body_z_bits
        type: b64
        doc: Sun-pointing body vector Z
      - id: adcs_config_tlm_satellite_tgt_track_body_x_bits
        type: b64
        doc: Target-tracking body vector X
      - id: adcs_config_tlm_satellite_tgt_track_body_y_bits
        type: b64
        doc: Target-tracking body vector Y
      - id: adcs_config_tlm_satellite_tgt_track_body_z_bits
        type: b64
        doc: Target-tracking body vector Z
      - id: adcs_config_tlm_satellite_sat_track_body_x_bits
        type: b64
        doc: Satellite-tracking body vector X
      - id: adcs_config_tlm_satellite_sat_track_body_y_bits
        type: b64
        doc: Satellite-tracking body vector Y
      - id: adcs_config_tlm_satellite_sat_track_body_z_bits
        type: b64
        doc: Satellite-tracking body vector Z
      - id: adcs_config_tlm_orbit_sat_epoch_bits
        type: b64
        doc: Orbit epoch (yyddd.ssssssss)
      - id: adcs_config_tlm_orbit_sat_incl_bits
        type: b64
        doc: Inclination (deg)
      - id: adcs_config_tlm_orbit_sat_raan_bits
        type: b64
        doc: Right ascension of ascending node (deg)
      - id: adcs_config_tlm_orbit_sat_eccen_bits
        type: b64
        doc: Eccentricity
      - id: adcs_config_tlm_orbit_sat_ap_bits
        type: b64
        doc: Argument of perigee (deg)
      - id: adcs_config_tlm_orbit_sat_ma_bits
        type: b64
        doc: Mean anomaly (deg)
      - id: adcs_config_tlm_orbit_sat_mm_bits
        type: b64
        doc: Mean motion (orbits/day)
      - id: adcs_config_tlm_orbit_sat_bstar_bits
        type: b64
        doc: B-star drag term
      - id: adcs_config_tlm_orbit_target_epoch_bits
        type: b64
        doc: Orbit epoch (yyddd.ssssssss)
      - id: adcs_config_tlm_orbit_target_incl_bits
        type: b64
        doc: Inclination (deg)
      - id: adcs_config_tlm_orbit_target_raan_bits
        type: b64
        doc: Right ascension of ascending node (deg)
      - id: adcs_config_tlm_orbit_target_eccen_bits
        type: b64
        doc: Eccentricity
      - id: adcs_config_tlm_orbit_target_ap_bits
        type: b64
        doc: Argument of perigee (deg)
      - id: adcs_config_tlm_orbit_target_ma_bits
        type: b64
        doc: Mean anomaly (deg)
      - id: adcs_config_tlm_orbit_target_mm_bits
        type: b64
        doc: Mean motion (orbits/day)
      - id: adcs_config_tlm_orbit_target_bstar_bits
        type: b64
        doc: B-star drag term
      - id: adcs_config_tlm_node_sel_rwl
        type: b8
        doc: Reaction wheel selection flags
      - id: adcs_config_tlm_node_sel_mag
        type: b8
        doc: Magnetometer selection flags
      - id: adcs_config_tlm_node_sel_fss
        type: b8
        doc: Fine sun sensor selection flags
      - id: adcs_config_tlm_node_sel_hss
        type: b8
        doc: Horizon sensor selection flags
      - id: adcs_config_tlm_node_sel_gyro
        type: b8
        doc: Gyroscope selection flags
      - id: adcs_config_tlm_node_sel_str
        type: b8
        doc: Star tracker selection flags
      - id: adcs_config_tlm_node_sel_gnss
        type: b8
        doc: GNSS selection flags
      - id: adcs_config_tlm_node_sel_ext
        type: b8
        doc: External sensor selection flags
      - id: adcs_config_tlm_rwl_rwl0_iw_bits
        type: b32
        doc: RWL0 inertia (kg m^2)
      - id: adcs_config_tlm_rwl_rwl0_hmax_bits
        type: b32
        doc: RWL0 max momentum (Nms)
      - id: adcs_config_tlm_rwl_rwl0_nmax_bits
        type: b32
        doc: RWL0 max torque (Nm)
      - id: adcs_config_tlm_rwl_rwl1_iw_bits
        type: b32
        doc: RWL1 inertia (kg m^2)
      - id: adcs_config_tlm_rwl_rwl1_hmax_bits
        type: b32
        doc: RWL1 max momentum (Nms)
      - id: adcs_config_tlm_rwl_rwl1_nmax_bits
        type: b32
        doc: RWL1 max torque (Nm)
      - id: adcs_config_tlm_rwl_rwl2_iw_bits
        type: b32
        doc: RWL2 inertia (kg m^2)
      - id: adcs_config_tlm_rwl_rwl2_hmax_bits
        type: b32
        doc: RWL2 max momentum (Nms)
      - id: adcs_config_tlm_rwl_rwl2_nmax_bits
        type: b32
        doc: RWL2 max torque (Nm)
      - id: adcs_config_tlm_rwl_rwl3_iw_bits
        type: b32
        doc: RWL3 inertia (kg m^2)
      - id: adcs_config_tlm_rwl_rwl3_hmax_bits
        type: b32
        doc: RWL3 max momentum (Nms)
      - id: adcs_config_tlm_rwl_rwl3_nmax_bits
        type: b32
        doc: RWL3 max torque (Nm)
      - id: adcs_config_tlm_rwl_n_del_bits
        type: b32
        doc: Wheel ramp torque (Nm)
      - id: adcs_config_tlm_rwl_scheme
        type: b3
        enum: adcs_rwl_scheme
        doc: Reaction wheel scheme
      - id: adcs_config_tlm_rwl_fail_id
        type: b3
        enum: adcs_rwl_fail_id
        doc: Failed wheel identifier
      - id: adcs_config_tlm_rwl_pyr_hnom_bits
        type: b32
        doc: Pyramid nominal momentum (Nms)
      - id: adcs_config_tlm_rwl_pyr_tilt_angle_bits
        type: b32
        doc: Pyramid tilt angle (deg)
      - id: adcs_config_tlm_asgp4_batch_size
        type: b16
        doc: GNSS measurements per TLE update
      - id: adcs_config_tlm_asgp4_max_time_between
        type: b32
        doc: Max time between GNSS measurements (s)
      - id: adcs_config_tlm_asgp4_max_pos_err
        type: b16
        doc: Max position error (km)
      - id: adcs_config_tlm_asgp4_time_gain_bits
        type: b32
        doc: Time offset compensation gain
      - id: adcs_config_tlm_asgp4_update_raan_incl
        type: b1
        doc: Update RAAN and inclination from GNSS
      - id: adcs_config_tlm_asgp4_update_eccen
        type: b1
        doc: Update eccentricity from GNSS
      - id: adcs_config_tlm_asgp4_update_ap_ma
        type: b1
        doc: Update Arg. Perigee and Mean Anomaly from GNSS
      - id: adcs_config_tlm_asgp4_update_time
        type: b1
        doc: Update epoch from GNSS
    instances:
      adcs_config_tlm_estimator_mag_r:
        value: '((adcs_config_tlm_estimator_mag_r_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_mag_r_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_mag_r_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_mag_r_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_mag_r_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_mag_r_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_mag_r_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_css_r:
        value: '((adcs_config_tlm_estimator_css_r_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_css_r_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_css_r_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_css_r_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_css_r_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_css_r_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_css_r_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_fss_r:
        value: '((adcs_config_tlm_estimator_fss_r_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_fss_r_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_fss_r_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_fss_r_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_fss_r_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_fss_r_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_fss_r_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_hss_r:
        value: '((adcs_config_tlm_estimator_hss_r_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_hss_r_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_hss_r_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_hss_r_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_hss_r_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_hss_r_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_hss_r_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_str_r:
        value: '((adcs_config_tlm_estimator_str_r_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_str_r_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_str_r_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_str_r_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_str_r_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_str_r_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_str_r_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_rkf_q:
        value: '((adcs_config_tlm_estimator_rkf_q_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_rkf_q_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_rkf_q_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_rkf_q_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_rkf_q_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_rkf_q_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_rkf_q_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_ekf_q:
        value: '((adcs_config_tlm_estimator_ekf_q_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_ekf_q_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_ekf_q_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_ekf_q_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_ekf_q_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_ekf_q_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_ekf_q_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_nut_deps:
        value: '((adcs_config_tlm_estimator_nut_deps_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_nut_deps_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_nut_deps_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_nut_deps_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_nut_deps_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_nut_deps_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_nut_deps_bits >> 23) & 255)))))'
      adcs_config_tlm_estimator_nut_dpsi:
        value: '((adcs_config_tlm_estimator_nut_dpsi_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_estimator_nut_dpsi_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_estimator_nut_dpsi_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_estimator_nut_dpsi_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_estimator_nut_dpsi_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_estimator_nut_dpsi_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_estimator_nut_dpsi_bits >> 23) & 255)))))'
      adcs_config_tlm_satellite_ixx:
        value: '((adcs_config_tlm_satellite_ixx_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_ixx_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_satellite_ixx_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_satellite_ixx_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_satellite_ixx_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_satellite_ixx_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_satellite_ixx_bits >> 23) & 255)))))'
      adcs_config_tlm_satellite_iyy:
        value: '((adcs_config_tlm_satellite_iyy_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_iyy_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_satellite_iyy_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_satellite_iyy_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_satellite_iyy_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_satellite_iyy_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_satellite_iyy_bits >> 23) & 255)))))'
      adcs_config_tlm_satellite_izz:
        value: '((adcs_config_tlm_satellite_izz_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_izz_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_satellite_izz_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_satellite_izz_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_satellite_izz_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_satellite_izz_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_satellite_izz_bits >> 23) & 255)))))'
      adcs_config_tlm_satellite_ixy:
        value: '((adcs_config_tlm_satellite_ixy_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_ixy_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_satellite_ixy_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_satellite_ixy_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_satellite_ixy_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_satellite_ixy_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_satellite_ixy_bits >> 23) & 255)))))'
      adcs_config_tlm_satellite_ixz:
        value: '((adcs_config_tlm_satellite_ixz_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_ixz_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_satellite_ixz_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_satellite_ixz_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_satellite_ixz_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_satellite_ixz_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_satellite_ixz_bits >> 23) & 255)))))'
      adcs_config_tlm_satellite_iyz:
        value: '((adcs_config_tlm_satellite_iyz_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_iyz_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_satellite_iyz_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_satellite_iyz_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_satellite_iyz_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_satellite_iyz_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_satellite_iyz_bits >> 23) & 255)))))'
      adcs_config_tlm_satellite_sun_point_body_x:
        value: '((adcs_config_tlm_satellite_sun_point_body_x_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_sun_point_body_x_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_sun_point_body_x_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_sun_point_body_x_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_sun_point_body_x_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_sun_point_body_x_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_sun_point_body_x_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_sun_point_body_y:
        value: '((adcs_config_tlm_satellite_sun_point_body_y_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_sun_point_body_y_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_sun_point_body_y_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_sun_point_body_y_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_sun_point_body_y_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_sun_point_body_y_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_sun_point_body_y_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_sun_point_body_z:
        value: '((adcs_config_tlm_satellite_sun_point_body_z_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_sun_point_body_z_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_sun_point_body_z_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_sun_point_body_z_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_sun_point_body_z_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_sun_point_body_z_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_sun_point_body_z_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_tgt_track_body_x:
        value: '((adcs_config_tlm_satellite_tgt_track_body_x_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_tgt_track_body_x_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_tgt_track_body_x_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_tgt_track_body_x_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_tgt_track_body_x_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_tgt_track_body_x_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_tgt_track_body_x_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_tgt_track_body_y:
        value: '((adcs_config_tlm_satellite_tgt_track_body_y_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_tgt_track_body_y_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_tgt_track_body_y_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_tgt_track_body_y_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_tgt_track_body_y_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_tgt_track_body_y_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_tgt_track_body_y_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_tgt_track_body_z:
        value: '((adcs_config_tlm_satellite_tgt_track_body_z_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_tgt_track_body_z_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_tgt_track_body_z_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_tgt_track_body_z_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_tgt_track_body_z_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_tgt_track_body_z_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_tgt_track_body_z_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_sat_track_body_x:
        value: '((adcs_config_tlm_satellite_sat_track_body_x_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_sat_track_body_x_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_sat_track_body_x_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_sat_track_body_x_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_sat_track_body_x_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_sat_track_body_x_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_sat_track_body_x_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_sat_track_body_y:
        value: '((adcs_config_tlm_satellite_sat_track_body_y_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_sat_track_body_y_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_sat_track_body_y_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_sat_track_body_y_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_sat_track_body_y_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_sat_track_body_y_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_sat_track_body_y_bits >> 52) & 2047)))))'
      adcs_config_tlm_satellite_sat_track_body_z:
        value: '((adcs_config_tlm_satellite_sat_track_body_z_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_satellite_sat_track_body_z_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_satellite_sat_track_body_z_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_satellite_sat_track_body_z_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_satellite_sat_track_body_z_bits >> 52) & 2047)
          - 1023)) : (1.0 + (adcs_config_tlm_satellite_sat_track_body_z_bits & 4503599627370495) / 4503599627370496.0) / (1
          << (1023 - ((adcs_config_tlm_satellite_sat_track_body_z_bits >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_epoch:
        value: '((adcs_config_tlm_orbit_sat_epoch_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_epoch_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_epoch_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_epoch_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_epoch_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_sat_epoch_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_epoch_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_incl:
        value: '((adcs_config_tlm_orbit_sat_incl_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_incl_bits >>
          52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_incl_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_incl_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_incl_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_sat_incl_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_incl_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_raan:
        value: '((adcs_config_tlm_orbit_sat_raan_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_raan_bits >>
          52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_raan_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_raan_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_raan_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_sat_raan_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_raan_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_eccen:
        value: '((adcs_config_tlm_orbit_sat_eccen_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_eccen_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_eccen_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_eccen_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_eccen_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_sat_eccen_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_eccen_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_ap:
        value: '((adcs_config_tlm_orbit_sat_ap_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_ap_bits >> 52)
          & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_ap_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_ap_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_ap_bits >> 52) & 2047) - 1023)) :
          (1.0 + (adcs_config_tlm_orbit_sat_ap_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_ap_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_ma:
        value: '((adcs_config_tlm_orbit_sat_ma_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_ma_bits >> 52)
          & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_ma_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_ma_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_ma_bits >> 52) & 2047) - 1023)) :
          (1.0 + (adcs_config_tlm_orbit_sat_ma_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_ma_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_mm:
        value: '((adcs_config_tlm_orbit_sat_mm_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_mm_bits >> 52)
          & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_mm_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_mm_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_mm_bits >> 52) & 2047) - 1023)) :
          (1.0 + (adcs_config_tlm_orbit_sat_mm_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_mm_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_sat_bstar:
        value: '((adcs_config_tlm_orbit_sat_bstar_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_sat_bstar_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_sat_bstar_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_sat_bstar_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_sat_bstar_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_sat_bstar_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_sat_bstar_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_epoch:
        value: '((adcs_config_tlm_orbit_target_epoch_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_epoch_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_epoch_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_epoch_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_epoch_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_epoch_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_epoch_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_incl:
        value: '((adcs_config_tlm_orbit_target_incl_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_incl_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_incl_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_incl_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_incl_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_incl_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_incl_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_raan:
        value: '((adcs_config_tlm_orbit_target_raan_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_raan_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_raan_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_raan_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_raan_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_raan_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_raan_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_eccen:
        value: '((adcs_config_tlm_orbit_target_eccen_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_eccen_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_eccen_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_eccen_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_eccen_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_eccen_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_eccen_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_ap:
        value: '((adcs_config_tlm_orbit_target_ap_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_ap_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_ap_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_ap_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_ap_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_ap_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_ap_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_ma:
        value: '((adcs_config_tlm_orbit_target_ma_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_ma_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_ma_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_ma_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_ma_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_ma_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_ma_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_mm:
        value: '((adcs_config_tlm_orbit_target_mm_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_mm_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_mm_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_mm_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_mm_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_mm_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_mm_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_orbit_target_bstar:
        value: '((adcs_config_tlm_orbit_target_bstar_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_orbit_target_bstar_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_config_tlm_orbit_target_bstar_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_config_tlm_orbit_target_bstar_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_config_tlm_orbit_target_bstar_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_config_tlm_orbit_target_bstar_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_config_tlm_orbit_target_bstar_bits
          >> 52) & 2047)))))'
      adcs_config_tlm_rwl_rwl0_iw:
        value: '((adcs_config_tlm_rwl_rwl0_iw_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl0_iw_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl0_iw_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl0_iw_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl0_iw_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl0_iw_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl0_iw_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl0_hmax:
        value: '((adcs_config_tlm_rwl_rwl0_hmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl0_hmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl0_hmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl0_hmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl0_hmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl0_hmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl0_hmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl0_nmax:
        value: '((adcs_config_tlm_rwl_rwl0_nmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl0_nmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl0_nmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl0_nmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl0_nmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl0_nmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl0_nmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl1_iw:
        value: '((adcs_config_tlm_rwl_rwl1_iw_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl1_iw_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl1_iw_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl1_iw_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl1_iw_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl1_iw_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl1_iw_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl1_hmax:
        value: '((adcs_config_tlm_rwl_rwl1_hmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl1_hmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl1_hmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl1_hmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl1_hmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl1_hmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl1_hmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl1_nmax:
        value: '((adcs_config_tlm_rwl_rwl1_nmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl1_nmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl1_nmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl1_nmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl1_nmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl1_nmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl1_nmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl2_iw:
        value: '((adcs_config_tlm_rwl_rwl2_iw_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl2_iw_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl2_iw_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl2_iw_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl2_iw_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl2_iw_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl2_iw_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl2_hmax:
        value: '((adcs_config_tlm_rwl_rwl2_hmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl2_hmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl2_hmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl2_hmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl2_hmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl2_hmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl2_hmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl2_nmax:
        value: '((adcs_config_tlm_rwl_rwl2_nmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl2_nmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl2_nmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl2_nmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl2_nmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl2_nmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl2_nmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl3_iw:
        value: '((adcs_config_tlm_rwl_rwl3_iw_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl3_iw_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl3_iw_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl3_iw_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl3_iw_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl3_iw_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl3_iw_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl3_hmax:
        value: '((adcs_config_tlm_rwl_rwl3_hmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl3_hmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl3_hmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl3_hmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl3_hmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl3_hmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl3_hmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_rwl3_nmax:
        value: '((adcs_config_tlm_rwl_rwl3_nmax_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_rwl3_nmax_bits >>
          23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_rwl3_nmax_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_rwl3_nmax_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_rwl3_nmax_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_rwl3_nmax_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_rwl3_nmax_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_n_del:
        value: '((adcs_config_tlm_rwl_n_del_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_n_del_bits >> 23) & 255)
          == 0 ? 0.0 : (((adcs_config_tlm_rwl_n_del_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_n_del_bits & 8388607)
          / 8388608.0) * (1 << (((adcs_config_tlm_rwl_n_del_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_n_del_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_n_del_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_pyr_hnom:
        value: '((adcs_config_tlm_rwl_pyr_hnom_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_pyr_hnom_bits >> 23)
          & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_pyr_hnom_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_pyr_hnom_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_pyr_hnom_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_pyr_hnom_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_pyr_hnom_bits >> 23) & 255)))))'
      adcs_config_tlm_rwl_pyr_tilt_angle:
        value: '((adcs_config_tlm_rwl_pyr_tilt_angle_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_rwl_pyr_tilt_angle_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_rwl_pyr_tilt_angle_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_rwl_pyr_tilt_angle_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_rwl_pyr_tilt_angle_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_rwl_pyr_tilt_angle_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_rwl_pyr_tilt_angle_bits >> 23) & 255)))))'
      adcs_config_tlm_asgp4_time_gain:
        value: '((adcs_config_tlm_asgp4_time_gain_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_config_tlm_asgp4_time_gain_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_config_tlm_asgp4_time_gain_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_config_tlm_asgp4_time_gain_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_config_tlm_asgp4_time_gain_bits >> 23) & 255) - 127)) : (1.0 + (adcs_config_tlm_asgp4_time_gain_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_config_tlm_asgp4_time_gain_bits >> 23) & 255)))))'
  adcs_torquers_tlm_packet:
    seq:
      - id: adcs_torquers_tlm_mtq0_current_peak_pos
        type: f4
        doc: Positive polarity peak current (A)
      - id: adcs_torquers_tlm_mtq0_current_avg_pos
        type: f4
        doc: Positive polarity average current (A)
      - id: adcs_torquers_tlm_mtq0_current_peak_neg
        type: f4
        doc: Negative polarity peak current (A)
      - id: adcs_torquers_tlm_mtq0_current_avg_neg
        type: f4
        doc: Negative polarity average current (A)
      - id: adcs_torquers_tlm_mtq0_polarity
        type: u1
        enum: adcs_mtq_polarity
        doc: Polarity on last control iteration
      - id: adcs_torquers_tlm_mtq0_cmd_dipole
        type: f8
        doc: Commanded dipole moment (A·m²)
      - id: adcs_torquers_tlm_mtq0_cmd_torque
        type: f4
        doc: Commanded torque (N·m)
      - id: adcs_torquers_tlm_mtq0_cmd_on_time
        type: s2
        doc: 'Commanded on-time (ms) Unit: ms.'
      - id: adcs_torquers_tlm_mtq1_current_peak_pos
        type: f4
        doc: Positive polarity peak current (A)
      - id: adcs_torquers_tlm_mtq1_current_avg_pos
        type: f4
        doc: Positive polarity average current (A)
      - id: adcs_torquers_tlm_mtq1_current_peak_neg
        type: f4
        doc: Negative polarity peak current (A)
      - id: adcs_torquers_tlm_mtq1_current_avg_neg
        type: f4
        doc: Negative polarity average current (A)
      - id: adcs_torquers_tlm_mtq1_polarity
        type: u1
        enum: adcs_mtq_polarity
        doc: Polarity on last control iteration
      - id: adcs_torquers_tlm_mtq1_cmd_dipole
        type: f8
        doc: Commanded dipole moment (A·m²)
      - id: adcs_torquers_tlm_mtq1_cmd_torque
        type: f4
        doc: Commanded torque (N·m)
      - id: adcs_torquers_tlm_mtq1_cmd_on_time
        type: s2
        doc: 'Commanded on-time (ms) Unit: ms.'
      - id: adcs_torquers_tlm_mtq2_current_peak_pos
        type: f4
        doc: Positive polarity peak current (A)
      - id: adcs_torquers_tlm_mtq2_current_avg_pos
        type: f4
        doc: Positive polarity average current (A)
      - id: adcs_torquers_tlm_mtq2_current_peak_neg
        type: f4
        doc: Negative polarity peak current (A)
      - id: adcs_torquers_tlm_mtq2_current_avg_neg
        type: f4
        doc: Negative polarity average current (A)
      - id: adcs_torquers_tlm_mtq2_polarity
        type: u1
        enum: adcs_mtq_polarity
        doc: Polarity on last control iteration
      - id: adcs_torquers_tlm_mtq2_cmd_dipole
        type: f8
        doc: Commanded dipole moment (A·m²)
      - id: adcs_torquers_tlm_mtq2_cmd_torque
        type: f4
        doc: Commanded torque (N·m)
      - id: adcs_torquers_tlm_mtq2_cmd_on_time
        type: s2
        doc: 'Commanded on-time (ms) Unit: ms.'
  adcs_mount_config_tlm_packet:
    seq:
      - id: adcs_mount_config_tlm_stack_x
        type: b4
        enum: adcs_axis_select
        doc: Stack X-axis mounting
      - id: adcs_mount_config_tlm_stack_y
        type: b4
        enum: adcs_axis_select
        doc: Stack Y-axis mounting
      - id: adcs_mount_config_tlm_stack_z
        type: b4
        enum: adcs_axis_select
        doc: Stack Z-axis mounting
      - id: adcs_mount_config_tlm_mtq0
        type: b4
        enum: adcs_axis_select
        doc: MTQ0 mounting axis
      - id: adcs_mount_config_tlm_mtq1
        type: b4
        enum: adcs_axis_select
        doc: MTQ1 mounting axis
      - id: adcs_mount_config_tlm_mtq2
        type: b4
        enum: adcs_axis_select
        doc: MTQ2 mounting axis
      - id: adcs_mount_config_tlm_rwl0
        type: b4
        enum: adcs_axis_select
        doc: RWL0 mounting axis
      - id: adcs_mount_config_tlm_rwl1
        type: b4
        enum: adcs_axis_select
        doc: RWL1 mounting axis
      - id: adcs_mount_config_tlm_rwl2
        type: b4
        enum: adcs_axis_select
        doc: RWL2 mounting axis
      - id: adcs_mount_config_tlm_rwl3
        type: b4
        enum: adcs_axis_select
        doc: RWL3 mounting axis
      - id: adcs_mount_config_tlm_rwl_pyr_alpha
        type: f8
        doc: Pyramid RWL alpha angle (deg)
      - id: adcs_mount_config_tlm_rwl_pyr_beta
        type: f8
        doc: Pyramid RWL beta angle (deg)
      - id: adcs_mount_config_tlm_rwl_pyr_gamma
        type: f8
        doc: Pyramid RWL gamma angle (deg)
      - id: adcs_mount_config_tlm_css0
        type: b4
        enum: adcs_axis_select
        doc: CSS0 mounting axis
      - id: adcs_mount_config_tlm_css1
        type: b4
        enum: adcs_axis_select
        doc: CSS1 mounting axis
      - id: adcs_mount_config_tlm_css2
        type: b4
        enum: adcs_axis_select
        doc: CSS2 mounting axis
      - id: adcs_mount_config_tlm_css3
        type: b4
        enum: adcs_axis_select
        doc: CSS3 mounting axis
      - id: adcs_mount_config_tlm_css4
        type: b4
        enum: adcs_axis_select
        doc: CSS4 mounting axis
      - id: adcs_mount_config_tlm_css5
        type: b4
        enum: adcs_axis_select
        doc: CSS5 mounting axis
      - id: adcs_mount_config_tlm_css6
        type: b4
        enum: adcs_axis_select
        doc: CSS6 mounting axis
      - id: adcs_mount_config_tlm_css7
        type: b4
        enum: adcs_axis_select
        doc: CSS7 mounting axis
      - id: adcs_mount_config_tlm_css8
        type: b4
        enum: adcs_axis_select
        doc: CSS8 mounting axis
      - id: adcs_mount_config_tlm_css9
        type: b4
        enum: adcs_axis_select
        doc: CSS9 mounting axis
      - id: adcs_mount_config_tlm_fss0_alpha
        type: f8
        doc: FSS0 alpha angle (deg)
      - id: adcs_mount_config_tlm_fss0_beta
        type: f8
        doc: FSS0 beta angle (deg)
      - id: adcs_mount_config_tlm_fss0_gamma
        type: f8
        doc: FSS0 gamma angle (deg)
      - id: adcs_mount_config_tlm_fss1_alpha
        type: f8
        doc: FSS1 alpha angle (deg)
      - id: adcs_mount_config_tlm_fss1_beta
        type: f8
        doc: FSS1 beta angle (deg)
      - id: adcs_mount_config_tlm_fss1_gamma
        type: f8
        doc: FSS1 gamma angle (deg)
      - id: adcs_mount_config_tlm_fss2_alpha
        type: f8
        doc: FSS2 alpha angle (deg)
      - id: adcs_mount_config_tlm_fss2_beta
        type: f8
        doc: FSS2 beta angle (deg)
      - id: adcs_mount_config_tlm_fss2_gamma
        type: f8
        doc: FSS2 gamma angle (deg)
      - id: adcs_mount_config_tlm_fss3_alpha
        type: f8
        doc: FSS3 alpha angle (deg)
      - id: adcs_mount_config_tlm_fss3_beta
        type: f8
        doc: FSS3 beta angle (deg)
      - id: adcs_mount_config_tlm_fss3_gamma
        type: f8
        doc: FSS3 gamma angle (deg)
      - id: adcs_mount_config_tlm_hss0_alpha
        type: f8
        doc: HSS0 alpha angle (deg)
      - id: adcs_mount_config_tlm_hss0_beta
        type: f8
        doc: HSS0 beta angle (deg)
      - id: adcs_mount_config_tlm_hss0_gamma
        type: f8
        doc: HSS0 gamma angle (deg)
      - id: adcs_mount_config_tlm_hss1_alpha
        type: f8
        doc: HSS1 alpha angle (deg)
      - id: adcs_mount_config_tlm_hss1_beta
        type: f8
        doc: HSS1 beta angle (deg)
      - id: adcs_mount_config_tlm_hss1_gamma
        type: f8
        doc: HSS1 gamma angle (deg)
      - id: adcs_mount_config_tlm_mag0_alpha
        type: f8
        doc: MAG0 alpha angle (deg)
      - id: adcs_mount_config_tlm_mag0_beta
        type: f8
        doc: MAG0 beta angle (deg)
      - id: adcs_mount_config_tlm_mag0_gamma
        type: f8
        doc: MAG0 gamma angle (deg)
      - id: adcs_mount_config_tlm_mag1_alpha
        type: f8
        doc: MAG1 alpha angle (deg)
      - id: adcs_mount_config_tlm_mag1_beta
        type: f8
        doc: MAG1 beta angle (deg)
      - id: adcs_mount_config_tlm_mag1_gamma
        type: f8
        doc: MAG1 gamma angle (deg)
      - id: adcs_mount_config_tlm_str0_alpha
        type: f8
        doc: STR0 alpha angle (deg)
      - id: adcs_mount_config_tlm_str0_beta
        type: f8
        doc: STR0 beta angle (deg)
      - id: adcs_mount_config_tlm_str0_gamma
        type: f8
        doc: STR0 gamma angle (deg)
      - id: adcs_mount_config_tlm_str1_alpha
        type: f8
        doc: STR1 alpha angle (deg)
      - id: adcs_mount_config_tlm_str1_beta
        type: f8
        doc: STR1 beta angle (deg)
      - id: adcs_mount_config_tlm_str1_gamma
        type: f8
        doc: STR1 gamma angle (deg)
      - id: adcs_mount_config_tlm_ext_sensor0_alpha
        type: f8
        doc: External sensor 0 alpha angle (deg)
      - id: adcs_mount_config_tlm_ext_sensor0_beta
        type: f8
        doc: External sensor 0 beta angle (deg)
      - id: adcs_mount_config_tlm_ext_sensor0_gamma
        type: f8
        doc: External sensor 0 gamma angle (deg)
      - id: adcs_mount_config_tlm_ext_sensor1_alpha
        type: f8
        doc: External sensor 1 alpha angle (deg)
      - id: adcs_mount_config_tlm_ext_sensor1_beta
        type: f8
        doc: External sensor 1 beta angle (deg)
      - id: adcs_mount_config_tlm_ext_sensor1_gamma
        type: f8
        doc: External sensor 1 gamma angle (deg)
      - id: adcs_mount_config_tlm_ext_gyr0_axis1
        type: b4
        enum: adcs_axis_select
        doc: External gyro 0 axis 1 mapping
      - id: adcs_mount_config_tlm_ext_gyr0_axis2
        type: b4
        enum: adcs_axis_select
        doc: External gyro 0 axis 2 mapping
      - id: adcs_mount_config_tlm_ext_gyr0_axis3
        type: b4
        enum: adcs_axis_select
        doc: External gyro 0 axis 3 mapping
      - id: adcs_mount_config_tlm_ext_gyr1_axis1
        type: b4
        enum: adcs_axis_select
        doc: External gyro 1 axis 1 mapping
      - id: adcs_mount_config_tlm_ext_gyr1_axis2
        type: b4
        enum: adcs_axis_select
        doc: External gyro 1 axis 2 mapping
      - id: adcs_mount_config_tlm_ext_gyr1_axis3
        type: b4
        enum: adcs_axis_select
        doc: External gyro 1 axis 3 mapping
  adcs_state_tlm_packet:
    seq:
      - id: adcs_state_tlm_op_mode
        type: u1
        enum: adcs_op_mode
        doc: ADCS operational mode (MANUAL or AUTO)
      - id: adcs_state_tlm_cmd_est_mode_main
        type: u1
        enum: adcs_est_mode
        doc: Main estimator mode
      - id: adcs_state_tlm_cmd_est_mode_backup
        type: u1
        enum: adcs_est_mode
        doc: Backup estimator mode
      - id: adcs_state_tlm_cmd_con_mode_mode
        type: u1
        enum: adcs_con_mode
        doc: Control mode
      - id: adcs_state_tlm_cmd_con_mode_mag_con_timeout
        type: u2
        doc: Magnetic control timeout (s)
      - id: adcs_state_tlm_actual_est_mode_main
        type: u1
        enum: adcs_est_mode
        doc: Main estimator mode
      - id: adcs_state_tlm_actual_est_mode_backup
        type: u1
        enum: adcs_est_mode
        doc: Backup estimator mode
      - id: adcs_state_tlm_actual_con_mode_mode
        type: u1
        enum: adcs_con_mode
        doc: Control mode
      - id: adcs_state_tlm_actual_con_mode_mag_con_timeout
        type: u2
        doc: Magnetic control timeout (s)
      - id: adcs_state_tlm_est_highres_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_state_tlm_est_highres_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_state_tlm_est_highres_quat_q0
        type: f4
        doc: Estimated ORC quaternion Q0
      - id: adcs_state_tlm_est_highres_quat_q1
        type: f4
        doc: Estimated ORC quaternion Q1
      - id: adcs_state_tlm_est_highres_quat_q2
        type: f4
        doc: Estimated ORC quaternion Q2
      - id: adcs_state_tlm_est_highres_quat_q3
        type: f4
        doc: Estimated ORC quaternion Q3
      - id: adcs_state_tlm_est_highres_rate_orc_x
        type: f4
        doc: Estimated body rate ORC X (deg/s)
      - id: adcs_state_tlm_est_highres_rate_orc_y
        type: f4
        doc: Estimated body rate ORC Y (deg/s)
      - id: adcs_state_tlm_est_highres_rate_orc_z
        type: f4
        doc: Estimated body rate ORC Z (deg/s)
      - id: adcs_state_tlm_est_backup_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_state_tlm_est_backup_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_state_tlm_est_backup_rpy_roll
        type: f8
        doc: Estimated roll angle (deg)
      - id: adcs_state_tlm_est_backup_rpy_pitch
        type: f8
        doc: Estimated pitch angle (deg)
      - id: adcs_state_tlm_est_backup_rpy_yaw
        type: f8
        doc: Estimated yaw angle (deg)
      - id: adcs_state_tlm_est_backup_quat_q0
        type: f8
        doc: Estimated ORC quaternion Q0
      - id: adcs_state_tlm_est_backup_quat_q1
        type: f8
        doc: Estimated ORC quaternion Q1
      - id: adcs_state_tlm_est_backup_quat_q2
        type: f8
        doc: Estimated ORC quaternion Q2
      - id: adcs_state_tlm_est_backup_quat_q3
        type: f8
        doc: Estimated ORC quaternion Q3
      - id: adcs_state_tlm_est_backup_gyro_bias_x
        type: f8
        doc: Estimated gyro bias X (deg/s)
      - id: adcs_state_tlm_est_backup_gyro_bias_y
        type: f8
        doc: Estimated gyro bias Y (deg/s)
      - id: adcs_state_tlm_est_backup_gyro_bias_z
        type: f8
        doc: Estimated gyro bias Z (deg/s)
      - id: adcs_state_tlm_est_backup_rate_orc_x
        type: f8
        doc: Estimated body rate ORC X (deg/s)
      - id: adcs_state_tlm_est_backup_rate_orc_y
        type: f8
        doc: Estimated body rate ORC Y (deg/s)
      - id: adcs_state_tlm_est_backup_rate_orc_z
        type: f8
        doc: Estimated body rate ORC Z (deg/s)
      - id: adcs_state_tlm_est_backup_rate_irc_x
        type: f8
        doc: Estimated body rate IRC X (deg/s)
      - id: adcs_state_tlm_est_backup_rate_irc_y
        type: f8
        doc: Estimated body rate IRC Y (deg/s)
      - id: adcs_state_tlm_est_backup_rate_irc_z
        type: f8
        doc: Estimated body rate IRC Z (deg/s)
      - id: adcs_state_tlm_est_backup_gyr_torque_x
        type: f4
        doc: Estimated gyroscopic torque X (N·m)
      - id: adcs_state_tlm_est_backup_gyr_torque_y
        type: f4
        doc: Estimated gyroscopic torque Y (N·m)
      - id: adcs_state_tlm_est_backup_gyr_torque_z
        type: f4
        doc: Estimated gyroscopic torque Z (N·m)
      - id: adcs_state_tlm_est_backup_innov_x
        type: f8
        doc: Innovation vector X
      - id: adcs_state_tlm_est_backup_innov_y
        type: f8
        doc: Innovation vector Y
      - id: adcs_state_tlm_est_backup_innov_z
        type: f8
        doc: Innovation vector Z
      - id: adcs_state_tlm_est_backup_stddev_rate_x
        type: f8
        doc: StdDev of estimated rate X (deg/s)
      - id: adcs_state_tlm_est_backup_stddev_rate_y
        type: f8
        doc: StdDev of estimated rate Y (deg/s)
      - id: adcs_state_tlm_est_backup_stddev_rate_z
        type: f8
        doc: StdDev of estimated rate Z (deg/s)
      - id: adcs_state_tlm_est_backup_stddev_q0
        type: f8
        doc: StdDev of estimated quaternion Q0
      - id: adcs_state_tlm_est_backup_stddev_q1
        type: f8
        doc: StdDev of estimated quaternion Q1
      - id: adcs_state_tlm_est_backup_stddev_q2
        type: f8
        doc: StdDev of estimated quaternion Q2
      - id: adcs_state_tlm_est_backup_mode_active
        type: u1
        enum: adcs_est_mode
        doc: Active estimator mode
  adcs_controller_tlm_packet:
    seq:
      - id: adcs_controller_tlm_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_controller_tlm_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_controller_tlm_rpy_cmd_roll
        type: f8
        doc: Commanded roll angle (deg)
      - id: adcs_controller_tlm_rpy_cmd_pitch
        type: f8
        doc: Commanded pitch angle (deg)
      - id: adcs_controller_tlm_rpy_cmd_yaw
        type: f8
        doc: Commanded yaw angle (deg)
      - id: adcs_controller_tlm_rpy_err_roll
        type: f8
        doc: Error roll angle, steering (deg)
      - id: adcs_controller_tlm_rpy_err_pitch
        type: f8
        doc: Error pitch angle, steering (deg)
      - id: adcs_controller_tlm_rpy_err_yaw
        type: f8
        doc: Error yaw angle, steering (deg)
      - id: adcs_controller_tlm_tgt_ref_lat
        type: f4
        doc: Reference ground/GEO target latitude (deg)
      - id: adcs_controller_tlm_tgt_ref_lon
        type: f4
        doc: Reference ground/GEO target longitude (deg)
      - id: adcs_controller_tlm_tgt_ref_alt
        type: f4
        doc: Reference ground/GEO target altitude (km)
      - id: adcs_controller_tlm_quat_err_q0
        type: f8
        doc: Control error quaternion vector Q0
      - id: adcs_controller_tlm_quat_err_q1
        type: f8
        doc: Control error quaternion vector Q1
      - id: adcs_controller_tlm_quat_err_q2
        type: f8
        doc: Control error quaternion vector Q2
      - id: adcs_controller_tlm_rwl0_cmd_speed
        type: f4
        doc: RWL0 speed command (rpm)
      - id: adcs_controller_tlm_rwl1_cmd_speed
        type: f4
        doc: RWL1 speed command (rpm)
      - id: adcs_controller_tlm_rwl2_cmd_speed
        type: f4
        doc: RWL2 speed command (rpm)
      - id: adcs_controller_tlm_rwl3_cmd_speed
        type: f4
        doc: RWL3 speed command (rpm)
      - id: adcs_controller_tlm_rwl0_cmd_mom
        type: f4
        doc: RWL0 momentum command (N.m.s)
      - id: adcs_controller_tlm_rwl1_cmd_mom
        type: f4
        doc: RWL1 momentum command (N.m.s)
      - id: adcs_controller_tlm_rwl2_cmd_mom
        type: f4
        doc: RWL2 momentum command (N.m.s)
      - id: adcs_controller_tlm_rwl3_cmd_mom
        type: f4
        doc: RWL3 momentum command (N.m.s)
      - id: adcs_controller_tlm_rwl0_cmd_torque
        type: f4
        doc: RWL0 torque command (N.m)
      - id: adcs_controller_tlm_rwl1_cmd_torque
        type: f4
        doc: RWL1 torque command (N.m)
      - id: adcs_controller_tlm_rwl2_cmd_torque
        type: f4
        doc: RWL2 torque command (N.m)
      - id: adcs_controller_tlm_rwl3_cmd_torque
        type: f4
        doc: RWL3 torque command (N.m)
      - id: adcs_controller_tlm_mtq0_cmd_dipole
        type: f8
        doc: MTQ0 dipole moment command (A·m²)
      - id: adcs_controller_tlm_mtq1_cmd_dipole
        type: f8
        doc: MTQ1 dipole moment command (A·m²)
      - id: adcs_controller_tlm_mtq2_cmd_dipole
        type: f8
        doc: MTQ2 dipole moment command (A·m²)
      - id: adcs_controller_tlm_mtq0_cmd_torque
        type: f4
        doc: MTQ0 torque command (N.m)
      - id: adcs_controller_tlm_mtq1_cmd_torque
        type: f4
        doc: MTQ1 torque command (N.m)
      - id: adcs_controller_tlm_mtq2_cmd_torque
        type: f4
        doc: MTQ2 torque command (N.m)
      - id: adcs_controller_tlm_mtq0_cmd_on_time
        type: s2
        doc: 'MTQ0 on-time command (ms) Unit: ms.'
      - id: adcs_controller_tlm_mtq1_cmd_on_time
        type: s2
        doc: 'MTQ1 on-time command (ms) Unit: ms.'
      - id: adcs_controller_tlm_mtq2_cmd_on_time
        type: s2
        doc: 'MTQ2 on-time command (ms) Unit: ms.'
      - id: adcs_controller_tlm_con_timeout
        type: u2
        doc: Control timeout (s)
      - id: adcs_controller_tlm_con_mode_active
        type: u1
        enum: adcs_con_mode
        doc: Active control mode
      - id: adcs_controller_tlm_rwl0_error_flag
        type: b1
        doc: RWL0 error flag
      - id: adcs_controller_tlm_rwl1_error_flag
        type: b1
        doc: RWL1 error flag
      - id: adcs_controller_tlm_rwl2_error_flag
        type: b1
        doc: RWL2 error flag
      - id: adcs_controller_tlm_rwl3_error_flag
        type: b1
        doc: RWL3 error flag
      - id: adcs_controller_tlm_rwl0_active_flag
        type: b1
        doc: RWL0 active flag
      - id: adcs_controller_tlm_rwl1_active_flag
        type: b1
        doc: RWL1 active flag
      - id: adcs_controller_tlm_rwl2_active_flag
        type: b1
        doc: RWL2 active flag
      - id: adcs_controller_tlm_rwl3_active_flag
        type: b1
        doc: RWL3 active flag
      - id: adcs_controller_tlm_stage
        type: b4
        enum: adcs_fmc_stage
        doc: Current FMC stage
  wod_eps_telemetry_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: eps_telemetry_p_iidiode_out
        type: f4
        doc: 'BCR output current. Uncalibrated equation: 0.014662757 x ADC Count (A)'
      - id: eps_telemetry_p_vidiode_out
        type: f4
        doc: 'BCR output voltage. Uncalibrated equation: 0.008993157 x ADC Count (V)'
      - id: eps_telemetry_p_i3v3_drw
        type: f4
        doc: '3V3 Current Draw of EPS. Uncalibrated equation: 0.001327547 x ADC Count (A)'
      - id: eps_telemetry_p_i5v_drw
        type: f4
        doc: '5V Current Draw of EPS. Uncalibrated equation: 0.001327547 x ADC Count (A)'
      - id: eps_telemetry_p_ipcm12v
        type: f4
        doc: 'Output Current of 12V Bus. Uncalibrated equation: 0.002066632361 x ADC Count (A)'
      - id: eps_telemetry_p_vpcm12v
        type: f4
        doc: 'Output Voltage of 12V Bus. Uncalibrated equation: 0.01349 x ADC Count (V)'
      - id: eps_telemetry_p_ipcmbatv
        type: f4
        doc: 'Output Current of Battery Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: eps_telemetry_p_vpcmbatv
        type: f4
        doc: 'Output Voltage of Battery Bus. Uncalibrated equation: 0.008978 x ADC Count (V)'
      - id: eps_telemetry_p_ipcm5v
        type: f4
        doc: 'Output Current of 5V Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: eps_telemetry_p_vpcm5v
        type: f4
        doc: 'Output Voltage of 5V Bus. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_ipcm3v3
        type: f4
        doc: 'Output Current of 3.3V Bus. Uncalibrated equation: 0.00681988679 x ADC Count (A)'
      - id: eps_telemetry_p_vpcm3v3
        type: f4
        doc: 'Output Voltage of 3.3V Bus. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_vsw4
        type: f4
        doc: 'Output Voltage Switch 4. Uncalibrated equation: 0.008993 x ADC Count (V)'
      - id: eps_telemetry_p_isw4
        type: f4
        doc: 'Output Current Switch 4. Uncalibrated equation: 0.006239 x ADC Count (A)'
      - id: eps_telemetry_p_vsw5
        type: f4
        doc: 'Output Voltage Switch 5. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_isw5
        type: f4
        doc: 'Output Current Switch 5. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw6
        type: f4
        doc: 'Output Voltage Switch 6. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_isw6
        type: f4
        doc: 'Output Current Switch 6. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw7
        type: f4
        doc: 'Output Voltage Switch 7. Uncalibrated equation: 0.005865 x ADC Count (V)'
      - id: eps_telemetry_p_isw7
        type: f4
        doc: 'Output Current Switch 7. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw8
        type: f4
        doc: 'Output Voltage Switch 8. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_isw8
        type: f4
        doc: 'Output Current Switch 8. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw9
        type: f4
        doc: 'Output Voltage Switch 9. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_isw9
        type: f4
        doc: 'Output Current Switch 9. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_vsw10
        type: f4
        doc: 'Output Voltage Switch 10. Uncalibrated equation: 0.004311 x ADC Count (V)'
      - id: eps_telemetry_p_isw10
        type: f4
        doc: 'Output Current Switch 10. Uncalibrated equation: 0.001328 x ADC Count (A)'
      - id: eps_telemetry_p_tbrd
        type: f4
        doc: 'Motherboard Temperature. Uncalibrated equation: (0.372434 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr1
        type: f4
        doc: 'Voltage feeding BCR1. Uncalibrated Conversion Equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr1a
        type: f4
        doc: 'Current BCR1, Connector SA1A. Uncalibrated Conversion Equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr1b
        type: f4
        doc: 'Current BCR1, Connector SA1B. Uncalibrated Conversion Equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr1a
        type: f4
        doc: 'Array Temp, Connector SA1A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr1b
        type: f4
        doc: 'Array Temp, Connector SA1B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr2
        type: f4
        doc: 'Voltage feeding BCR2. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr2a
        type: f4
        doc: 'Current BCR2, Connector SA2A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr2b
        type: f4
        doc: 'Current BCR2, Connector SA2B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr2a
        type: f4
        doc: 'Array Temp, Connector SA2A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr2b
        type: f4
        doc: 'Array Temp, Connector SA2B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr3
        type: f4
        doc: 'Voltage feeding BCR3. Uncalibrated equation: 0.0099706 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr3a
        type: f4
        doc: 'Current BCR3, Connector SA3A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr3b
        type: f4
        doc: 'Current BCR3, Connector SA3B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr3a
        type: f4
        doc: 'Array Temp, Connector SA3A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr3b
        type: f4
        doc: 'Array Temp, Connector SA3B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr4
        type: f4
        doc: 'Voltage feeding BCR4. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr4a
        type: f4
        doc: 'Current BCR4, Connector SA4A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr4b
        type: f4
        doc: 'Current BCR4, Connector SA4B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr4a
        type: f4
        doc: 'Array Temp, Connector SA4A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr4b
        type: f4
        doc: 'Array Temp, Connector SA4B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr5
        type: f4
        doc: 'Voltage feeding BCR5. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr5a
        type: f4
        doc: 'Current BCR5, Connector SA5A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr5b
        type: f4
        doc: 'Current BCR5, Connector SA5B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr5a
        type: f4
        doc: 'Array Temp, Connector SA5A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr5b
        type: f4
        doc: 'Array Temp, Connector SA5B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr6
        type: f4
        doc: 'Voltage feeding BCR6. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr6a
        type: f4
        doc: 'Current BCR6, Connector SA6A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr6b
        type: f4
        doc: 'Current BCR6, Connector SA6B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr6a
        type: f4
        doc: 'Array Temp, Connector SA6A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr6b
        type: f4
        doc: 'Array Temp, Connector SA6B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr7
        type: f4
        doc: 'Voltage feeding BCR7. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr7a
        type: f4
        doc: 'Current BCR7, Connector SA7A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr7b
        type: f4
        doc: 'Current BCR7, Connector SA7B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr7a
        type: f4
        doc: 'Array Temp, Connector SA7A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr7b
        type: f4
        doc: 'Array Temp, Connector SA7B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr8
        type: f4
        doc: 'Voltage feeding BCR8. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr8a
        type: f4
        doc: 'Current BCR8, Connector SA8A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr8b
        type: f4
        doc: 'Current BCR8, Connector SA8B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr8a
        type: f4
        doc: 'Array Temp, Connector SA8A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr8b
        type: f4
        doc: 'Array Temp, Connector SA8B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_vbcr9
        type: f4
        doc: 'Voltage feeding BCR9. Uncalibrated equation: 0.0322581 x ADC Count (V)'
      - id: eps_telemetry_p_ibcr9a
        type: f4
        doc: 'Current BCR9, Connector SA9A. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_ibcr9b
        type: f4
        doc: 'Current BCR9, Connector SA9B. Uncalibrated equation: 0.0009775 x ADC Count (A)'
      - id: eps_telemetry_p_tbcr9a
        type: f4
        doc: 'Array Temp, Connector SA9A. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tbcr9b
        type: f4
        doc: 'Array Temp, Connector SA9B. Uncalibrated equation: (0.4963 x ADC Count) - 273.15 (°C)'
      - id: eps_telemetry_p_tlm_tbrd_db
        type: f4
        doc: 'Daughterboard Temperature. Uncalibrated equation: (0.372434 x ADC Count) - 273.15 (°C)'
  wod_eps_status_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: eps_status_p_eps_board_status
        type: u4
      - id: eps_status_p_eps_last_error
        type: u4
      - id: eps_status_p_eps_version
        type: u4
      - id: eps_status_p_eps_checksum
        type: u4
      - id: eps_status_p_eps_revision
        type: u4
      - id: eps_status_p_eps_communications_watchdog_period
        type: u2
      - id: eps_status_p_eps_number_of_brownout_resets
        type: u4
      - id: eps_status_p_eps_number_of_auto_software_resets
        type: u4
      - id: eps_status_p_eps_number_of_manual_resets
        type: u4
      - id: eps_status_p_eps_number_of_comms_wdt_resets
        type: u2
      - id: eps_status_p_eps_actual_state_of_all_pdms
        type: u4
      - id: eps_status_p_eps_expected_state_of_all_pdms
        type: u4
      - id: eps_status_p_eps_initial_state_of_all_pdms
        type: u4
      - id: eps_status_p_eps_pdm_4_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_4_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_4_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_5_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_5_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_5_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_6_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_6_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_6_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_7_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_7_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_7_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_8_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_8_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_8_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_9_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_9_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_9_current_timer_value
        type: u2
      - id: eps_status_p_eps_pdm_10_actual_status
        type: u2
      - id: eps_status_p_eps_pdm_10_timer_limit
        type: u2
      - id: eps_status_p_eps_pdm_10_current_timer_value
        type: u2
  wod_subsystems_status_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: subsys_status_p_eps_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_eps_error_code_raw
        type: b32
      - id: subsys_status_p_adcs_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_adcs_error_code_raw
        type: b32
      - id: subsys_status_p_gnss_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_gnss_error_code_raw
        type: b32
      - id: subsys_status_p_clk_tree_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_clk_tree_error_code
        type: s4
      - id: subsys_status_p_gnss_eth_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_gnss_eth_error_code_raw
        type: b32
      - id: subsys_status_p_payload_state
        type: b2
        enum: subsys_operational_state
      - id: subsys_status_p_payload_error_code_raw
        type: b32
    instances:
      subsys_status_p_eps_error_code:
        value: 'subsys_status_p_eps_error_code_raw >= 2147483648 ? subsys_status_p_eps_error_code_raw - 4294967296 : subsys_status_p_eps_error_code_raw'
      subsys_status_p_adcs_error_code:
        value: 'subsys_status_p_adcs_error_code_raw >= 2147483648 ? subsys_status_p_adcs_error_code_raw - 4294967296 : subsys_status_p_adcs_error_code_raw'
      subsys_status_p_gnss_error_code:
        value: 'subsys_status_p_gnss_error_code_raw >= 2147483648 ? subsys_status_p_gnss_error_code_raw - 4294967296 : subsys_status_p_gnss_error_code_raw'
      subsys_status_p_gnss_eth_error_code:
        value: 'subsys_status_p_gnss_eth_error_code_raw >= 2147483648 ? subsys_status_p_gnss_eth_error_code_raw - 4294967296
          : subsys_status_p_gnss_eth_error_code_raw'
      subsys_status_p_payload_error_code:
        value: 'subsys_status_p_payload_error_code_raw >= 2147483648 ? subsys_status_p_payload_error_code_raw - 4294967296
          : subsys_status_p_payload_error_code_raw'
  wod_bat_status_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: bat_status_p_bat_board_status
        type: u2
      - id: bat_status_p_bat_last_error
        type: u2
      - id: bat_status_p_bat_version
        type: u2
      - id: bat_status_p_bat_checksum
        type: u2
      - id: bat_status_p_bat_number_of_brownout_resets
        type: u2
      - id: bat_status_p_bat_number_of_auto_software_resets
        type: u4
      - id: bat_status_p_bat_number_of_manual_resets
        type: u2
      - id: bat_status_p_bat_heater_controller_status
        type: u2
  wod_bat_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: bat_tlm_p_bat_vbat
        type: f4
      - id: bat_tlm_p_bat_ibat
        type: f4
      - id: bat_tlm_p_bat_idirbat
        type: b1
        enum: bat_charging_state
      - id: bat_tlm_p_bat_tbrd_bits
        type: b32
      - id: bat_tlm_p_bat_ipcm5v_bits
        type: b32
      - id: bat_tlm_p_bat_vpcm5v_bits
        type: b32
      - id: bat_tlm_p_bat_ipcm3v3_bits
        type: b32
      - id: bat_tlm_p_bat_vpcm3v3_bits
        type: b32
      - id: bat_tlm_p_bat_tbat1_bits
        type: b32
      - id: bat_tlm_p_bat_hbat1
        type: b1
      - id: bat_tlm_p_bat_tbat2_bits
        type: b32
      - id: bat_tlm_p_bat_hbat2
        type: b1
      - id: bat_tlm_p_bat_tbat3_bits
        type: b32
      - id: bat_tlm_p_bat_hbat3
        type: b1
      - id: bat_tlm_p_bat_tbat4_bits
        type: b32
      - id: bat_tlm_p_bat_hbat4
        type: b1
    instances:
      bat_tlm_p_bat_tbrd:
        value: '((bat_tlm_p_bat_tbrd_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbrd_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbrd_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbrd_bits & 8388607) / 8388608.0) * (1
          << (((bat_tlm_p_bat_tbrd_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbrd_bits & 8388607) / 8388608.0) /
          (1 << (127 - ((bat_tlm_p_bat_tbrd_bits >> 23) & 255)))))'
      bat_tlm_p_bat_ipcm5v:
        value: '((bat_tlm_p_bat_ipcm5v_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255) == 0 ?
          0.0 : (((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_ipcm5v_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_ipcm5v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_ipcm5v_bits >> 23) & 255)))))'
      bat_tlm_p_bat_vpcm5v:
        value: '((bat_tlm_p_bat_vpcm5v_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255) == 0 ?
          0.0 : (((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_vpcm5v_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_vpcm5v_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_vpcm5v_bits >> 23) & 255)))))'
      bat_tlm_p_bat_ipcm3v3:
        value: '((bat_tlm_p_bat_ipcm3v3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255) == 0
          ? 0.0 : (((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_ipcm3v3_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_ipcm3v3_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_ipcm3v3_bits >> 23) & 255)))))'
      bat_tlm_p_bat_vpcm3v3:
        value: '((bat_tlm_p_bat_vpcm3v3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255) == 0
          ? 0.0 : (((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_vpcm3v3_bits & 8388607) / 8388608.0)
          * (1 << (((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_vpcm3v3_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_vpcm3v3_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat1:
        value: '((bat_tlm_p_bat_tbat1_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat1_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat1_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat1_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat1_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat1_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat1_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat2:
        value: '((bat_tlm_p_bat_tbat2_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat2_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat2_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat2_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat2_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat2_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat2_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat3:
        value: '((bat_tlm_p_bat_tbat3_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat3_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat3_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat3_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat3_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat3_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat3_bits >> 23) & 255)))))'
      bat_tlm_p_bat_tbat4:
        value: '((bat_tlm_p_bat_tbat4_bits >> 31) == 1 ? -1.0 : 1.0) * (((bat_tlm_p_bat_tbat4_bits >> 23) & 255) == 0 ? 0.0
          : (((bat_tlm_p_bat_tbat4_bits >> 23) & 255) >= 127 ? (1.0 + (bat_tlm_p_bat_tbat4_bits & 8388607) / 8388608.0) *
          (1 << (((bat_tlm_p_bat_tbat4_bits >> 23) & 255) - 127)) : (1.0 + (bat_tlm_p_bat_tbat4_bits & 8388607) / 8388608.0)
          / (1 << (127 - ((bat_tlm_p_bat_tbat4_bits >> 23) & 255)))))'
  wod_adcs_cubesense_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: adcs_cubesense_tlm_p_mcu_current
        type: f4
      - id: adcs_cubesense_tlm_p_mcu_voltage
        type: f4
      - id: adcs_cubesense_tlm_p_mcu_temperature
        type: f4
      - id: adcs_cubesense_tlm_p_cam_current
        type: f4
      - id: adcs_cubesense_tlm_p_sram_current
        type: f4
      - id: adcs_cubesense_tlm_p_cam_max_current
        type: f4
      - id: adcs_cubesense_tlm_p_sram_max_current
        type: f4
      - id: adcs_cubesense_tlm_p_cam_overcurrent
        type: b1
      - id: adcs_cubesense_tlm_p_sram_overcurrent
        type: b1
      - id: adcs_cubesense_tlm_p_cam_light_threshold
        type: b16
      - id: adcs_cubesense_tlm_p_cam_auto_adjust
        type: b1
      - id: adcs_cubesense_tlm_p_cam_exposure
        type: b16
      - id: adcs_cubesense_tlm_p_cam_agc
        type: b8
      - id: adcs_cubesense_tlm_p_cam_blue_gain
        type: b8
      - id: adcs_cubesense_tlm_p_cam_red_gain
        type: b8
  wod_adcs_cubecomputer_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: adcs_cubecomputer_tlm_p_selected_nodes_wheels
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_mag
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_fss
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_gyro
        type: b1
      - id: adcs_cubecomputer_tlm_p_selected_nodes_gnss
        type: b1
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_rwl0
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel0 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_rwl1
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel1 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_rwl2
        type: b3
        enum: adcs_power_state
        doc: Reaction Wheel2 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_mag0
        type: b3
        enum: adcs_power_state
        doc: MAG0 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_gyro0
        type: b3
        enum: adcs_power_state
        doc: GYRO power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_gyro1
        type: b3
        enum: adcs_power_state
        doc: GYR1 power state
      - id: adcs_cubecomputer_tlm_p_adcs_pwr_fss0
        type: b3
        enum: adcs_power_state
        doc: SUN0 power state
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_global_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_none_expected
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_none_discovered_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_expected_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_config_persist_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_error_code
        type: u4
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor4_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_sensor8_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel1_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel2_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_error_code
        type: b32
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_unexpected_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_comms_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_node_type_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_serial_match_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_addr_assign_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_abstract_type_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_port_diagnostics_wheel3_serial_resolve_error
        type: b1
      - id: adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_mcu_current_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_primary_temp_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_mag_red_temp_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_uart_bytes_recv
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_uart_error_flags
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_secs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_nsecs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_gnss_secs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_gnss_nsecs
        type: b32
      - id: adcs_cubecomputer_tlm_p_gnss_valid
        type: b1
    instances:
      adcs_cubecomputer_tlm_p_mag_mcu_temp:
        value: '((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_mcu_temp_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_mcu_current:
        value: '((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_mcu_current_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_current_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_current_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_mcu_current_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_mcu_voltage:
        value: '((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_mcu_voltage_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_primary_temp:
        value: '((adcs_cubecomputer_tlm_p_mag_primary_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_primary_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_primary_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_primary_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_primary_temp_bits >> 23) & 255) - 127)) : (1.0 +
          (adcs_cubecomputer_tlm_p_mag_primary_temp_bits & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_primary_temp_bits
          >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_mag_red_temp:
        value: '((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_mag_red_temp_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_mag_red_temp_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_mag_red_temp_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_mag_red_temp_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_pos_ecef_x:
        value: '((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_pos_ecef_x_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_pos_ecef_y:
        value: '((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_pos_ecef_y_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_pos_ecef_z:
        value: '((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_pos_ecef_z_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_vel_ecef_x:
        value: '((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_vel_ecef_x_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_vel_ecef_y:
        value: '((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_vel_ecef_y_bits >> 23) & 255)))))'
      adcs_cubecomputer_tlm_p_gnss_vel_ecef_z:
        value: '((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_cubecomputer_tlm_p_gnss_vel_ecef_z_bits >> 23) & 255)))))'
  wod_power_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: power_tlm_status
        type: u1
        enum: power_status
        doc: Power FSM state
      - id: power_tlm_charging
        type: u1
        enum: power_charging_state
        doc: Battery charging direction
      - id: power_tlm_vbat
        type: f4
        doc: Battery output voltage (V)
      - id: power_tlm_vpcm3v3
        type: f4
        doc: 3V3 bus voltage (V)
      - id: power_tlm_ipcm3v3
        type: f4
        doc: 3v3 bus current (A)
      - id: power_tlm_vpcm5v
        type: f4
        doc: 5V bus voltage (V)
      - id: power_tlm_ipcm5v
        type: f4
        doc: 5V bus current (A)
      - id: power_tlm_vpcm12v
        type: f4
        doc: 12V bus voltage (V)
      - id: power_tlm_ipcm12v
        type: f4
        doc: 12V bus current (A)
      - id: power_tlm_vbcr7
        type: f4
        doc: BCR7 input voltage (V)
      - id: power_tlm_ibcr7
        type: f4
        doc: BCR7 input current SA7A (A)
      - id: power_tlm_vbcr6
        type: f4
        doc: BCR6 input voltage (V)
      - id: power_tlm_ibcr6
        type: f4
        doc: BCR6 input current SA6A (A)
      - id: power_tlm_vbcr1
        type: f4
        doc: BCR1 input voltage (V)
      - id: power_tlm_ibcr1
        type: f4
        doc: BCR1 input current SA1A (A)
      - id: power_tlm_vbcr4
        type: f4
        doc: BCR4 input voltage (V)
      - id: power_tlm_ibcr4
        type: f4
        doc: BCR4 input current SA4A (A)
      - id: power_tlm_vbcr5
        type: f4
        doc: BCR5 input voltage (V)
      - id: power_tlm_ibcr5
        type: f4
        doc: BCR5 input current SA5A (A)
      - id: power_tlm_vbcr3
        type: f4
        doc: BCR3 input voltage (V)
      - id: power_tlm_ibcr3
        type: f4
        doc: BCR3 input current SA3A (A)
      - id: power_tlm_vbcr2
        type: f4
        doc: BCR2 input voltage (V)
      - id: power_tlm_ibcr2
        type: f4
        doc: BCR2 input current SA2A (A)
      - id: power_tlm_v_obc
        type: f4
        doc: OBC switch (SW3/SW4) output voltage (V)
      - id: power_tlm_i_obc
        type: f4
        doc: OBC switch (SW3/SW4) output current (A)
      - id: power_tlm_v_gnss
        type: f4
        doc: GNSS switch (SW7) output voltage (V)
      - id: power_tlm_i_gnss
        type: f4
        doc: GNSS switch (SW7) output current (A)
      - id: power_tlm_v_gnss_eth
        type: f4
        doc: GNSS ETH switch (SW8) output voltage (V)
      - id: power_tlm_i_gnss_eth
        type: f4
        doc: GNSS ETH switch (SW8) output current (A)
      - id: power_tlm_v_gnss_clk
        type: f4
        doc: GNSS clock tree switch (SW9) output voltage (V)
      - id: power_tlm_i_gnss_clk
        type: f4
        doc: GNSS clock tree switch (SW9) output current (A)
      - id: power_tlm_v_adcs
        type: f4
        doc: ADCS switch (SW10) output voltage (V)
      - id: power_tlm_i_adcs
        type: f4
        doc: ADCS switch (SW10) output current (A)
      - id: power_tlm_v_payload
        type: f4
        doc: Payload switch (SW3/SW4) output voltage (V)
      - id: power_tlm_i_payload
        type: f4
        doc: Payload switch (SW3/SW4) output current (A)
      - id: power_tlm_v_tcc_ant_dep
        type: f4
        doc: TCC antenna deploy switch (SW5) output voltage (V)
      - id: power_tlm_i_tcc_ant_dep
        type: f4
        doc: TCC antenna deploy switch (SW5) output current (A)
      - id: power_tlm_v_payload_ant_dep
        type: f4
        doc: Payload antenna deploy switch (SW6) output voltage (V)
      - id: power_tlm_i_payload_ant_dep
        type: f4
        doc: Payload antenna deploy switch (SW6) output current (A)
  wod_adcs_state_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: adcs_state_tlm_op_mode
        type: u1
        enum: adcs_op_mode
        doc: ADCS operational mode (MANUAL or AUTO)
      - id: adcs_state_tlm_cmd_est_mode_main
        type: u1
        enum: adcs_est_mode
        doc: Main estimator mode
      - id: adcs_state_tlm_cmd_est_mode_backup
        type: u1
        enum: adcs_est_mode
        doc: Backup estimator mode
      - id: adcs_state_tlm_cmd_con_mode_mode
        type: u1
        enum: adcs_con_mode
        doc: Control mode
      - id: adcs_state_tlm_cmd_con_mode_mag_con_timeout
        type: u2
        doc: Magnetic control timeout (s)
      - id: adcs_state_tlm_actual_est_mode_main
        type: u1
        enum: adcs_est_mode
        doc: Main estimator mode
      - id: adcs_state_tlm_actual_est_mode_backup
        type: u1
        enum: adcs_est_mode
        doc: Backup estimator mode
      - id: adcs_state_tlm_actual_con_mode_mode
        type: u1
        enum: adcs_con_mode
        doc: Control mode
      - id: adcs_state_tlm_actual_con_mode_mag_con_timeout
        type: u2
        doc: Magnetic control timeout (s)
      - id: adcs_state_tlm_est_highres_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_state_tlm_est_highres_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_state_tlm_est_highres_quat_q0
        type: f4
        doc: Estimated ORC quaternion Q0
      - id: adcs_state_tlm_est_highres_quat_q1
        type: f4
        doc: Estimated ORC quaternion Q1
      - id: adcs_state_tlm_est_highres_quat_q2
        type: f4
        doc: Estimated ORC quaternion Q2
      - id: adcs_state_tlm_est_highres_quat_q3
        type: f4
        doc: Estimated ORC quaternion Q3
      - id: adcs_state_tlm_est_highres_rate_orc_x
        type: f4
        doc: Estimated body rate ORC X (deg/s)
      - id: adcs_state_tlm_est_highres_rate_orc_y
        type: f4
        doc: Estimated body rate ORC Y (deg/s)
      - id: adcs_state_tlm_est_highres_rate_orc_z
        type: f4
        doc: Estimated body rate ORC Z (deg/s)
      - id: adcs_state_tlm_est_backup_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_state_tlm_est_backup_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_state_tlm_est_backup_rpy_roll
        type: f8
        doc: Estimated roll angle (deg)
      - id: adcs_state_tlm_est_backup_rpy_pitch
        type: f8
        doc: Estimated pitch angle (deg)
      - id: adcs_state_tlm_est_backup_rpy_yaw
        type: f8
        doc: Estimated yaw angle (deg)
      - id: adcs_state_tlm_est_backup_quat_q0
        type: f8
        doc: Estimated ORC quaternion Q0
      - id: adcs_state_tlm_est_backup_quat_q1
        type: f8
        doc: Estimated ORC quaternion Q1
      - id: adcs_state_tlm_est_backup_quat_q2
        type: f8
        doc: Estimated ORC quaternion Q2
      - id: adcs_state_tlm_est_backup_quat_q3
        type: f8
        doc: Estimated ORC quaternion Q3
      - id: adcs_state_tlm_est_backup_gyro_bias_x
        type: f8
        doc: Estimated gyro bias X (deg/s)
      - id: adcs_state_tlm_est_backup_gyro_bias_y
        type: f8
        doc: Estimated gyro bias Y (deg/s)
      - id: adcs_state_tlm_est_backup_gyro_bias_z
        type: f8
        doc: Estimated gyro bias Z (deg/s)
      - id: adcs_state_tlm_est_backup_rate_orc_x
        type: f8
        doc: Estimated body rate ORC X (deg/s)
      - id: adcs_state_tlm_est_backup_rate_orc_y
        type: f8
        doc: Estimated body rate ORC Y (deg/s)
      - id: adcs_state_tlm_est_backup_rate_orc_z
        type: f8
        doc: Estimated body rate ORC Z (deg/s)
      - id: adcs_state_tlm_est_backup_rate_irc_x
        type: f8
        doc: Estimated body rate IRC X (deg/s)
      - id: adcs_state_tlm_est_backup_rate_irc_y
        type: f8
        doc: Estimated body rate IRC Y (deg/s)
      - id: adcs_state_tlm_est_backup_rate_irc_z
        type: f8
        doc: Estimated body rate IRC Z (deg/s)
      - id: adcs_state_tlm_est_backup_gyr_torque_x
        type: f4
        doc: Estimated gyroscopic torque X (N·m)
      - id: adcs_state_tlm_est_backup_gyr_torque_y
        type: f4
        doc: Estimated gyroscopic torque Y (N·m)
      - id: adcs_state_tlm_est_backup_gyr_torque_z
        type: f4
        doc: Estimated gyroscopic torque Z (N·m)
      - id: adcs_state_tlm_est_backup_innov_x
        type: f8
        doc: Innovation vector X
      - id: adcs_state_tlm_est_backup_innov_y
        type: f8
        doc: Innovation vector Y
      - id: adcs_state_tlm_est_backup_innov_z
        type: f8
        doc: Innovation vector Z
      - id: adcs_state_tlm_est_backup_stddev_rate_x
        type: f8
        doc: StdDev of estimated rate X (deg/s)
      - id: adcs_state_tlm_est_backup_stddev_rate_y
        type: f8
        doc: StdDev of estimated rate Y (deg/s)
      - id: adcs_state_tlm_est_backup_stddev_rate_z
        type: f8
        doc: StdDev of estimated rate Z (deg/s)
      - id: adcs_state_tlm_est_backup_stddev_q0
        type: f8
        doc: StdDev of estimated quaternion Q0
      - id: adcs_state_tlm_est_backup_stddev_q1
        type: f8
        doc: StdDev of estimated quaternion Q1
      - id: adcs_state_tlm_est_backup_stddev_q2
        type: f8
        doc: StdDev of estimated quaternion Q2
      - id: adcs_state_tlm_est_backup_mode_active
        type: u1
        enum: adcs_est_mode
        doc: Active estimator mode
  wod_adcs_fss0_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: adcs_fss0_tlm_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_fss0_tlm_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_fss0_tlm_alpha
        type: f8
        doc: Raw alpha angle (deg)
      - id: adcs_fss0_tlm_beta
        type: f8
        doc: Raw beta angle (deg)
      - id: adcs_fss0_tlm_capture_result
        type: b3
        enum: fss_capture_result
        doc: Image capture status
      - id: adcs_fss0_tlm_detection_result
        type: b3
        enum: fss_detect_result
        doc: Sun detection status
      - id: adcs_fss0_tlm_is_valid
        type: b1
        doc: Raw telemetry valid flag
      - id: adcs_fss0_tlm_cal_vec_x_bits
        type: b64
        doc: Calibrated sun unit vector X
      - id: adcs_fss0_tlm_cal_vec_y_bits
        type: b64
        doc: Calibrated sun unit vector Y
      - id: adcs_fss0_tlm_cal_vec_z_bits
        type: b64
        doc: Calibrated sun unit vector Z
      - id: adcs_fss0_tlm_is_best
        type: b1
        doc: Best sensor for estimators flag
      - id: adcs_fss0_tlm_mcu_temp
        type: f4
        doc: MCU temperature (C)
      - id: adcs_fss0_tlm_mcu_current
        type: f4
        doc: MCU current (A)
      - id: adcs_fss0_tlm_mcu_voltage
        type: f4
        doc: MCU supply voltage (V)
      - id: adcs_fss0_tlm_cam_current
        type: f4
        doc: Camera current (A)
      - id: adcs_fss0_tlm_sram_current
        type: f4
        doc: SRAM current (A)
      - id: adcs_fss0_tlm_overcurrent_cam
        type: b1
        doc: Camera overcurrent detected
      - id: adcs_fss0_tlm_overcurrent_sram
        type: b1
        doc: SRAM overcurrent detected
      - id: adcs_fss0_tlm_cam_cnf_threshold
        type: b16
        doc: Light detection threshold
      - id: adcs_fss0_tlm_cam_cnf_auto_adjust
        type: b1
        doc: Auto-adjust enable flag
      - id: adcs_fss0_tlm_cam_cnf_exposure
        type: b16
        doc: Exposure value
      - id: adcs_fss0_tlm_cam_cnf_agc
        type: b8
        doc: AGC value
      - id: adcs_fss0_tlm_cam_cnf_blue_gain
        type: b8
        doc: Blue channel gain
      - id: adcs_fss0_tlm_cam_cnf_red_gain
        type: b8
        doc: Red channel gain
    instances:
      adcs_fss0_tlm_cal_vec_x:
        value: '((adcs_fss0_tlm_cal_vec_x_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_fss0_tlm_cal_vec_x_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_fss0_tlm_cal_vec_x_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_fss0_tlm_cal_vec_x_bits >> 52) & 2047)))))'
      adcs_fss0_tlm_cal_vec_y:
        value: '((adcs_fss0_tlm_cal_vec_y_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_fss0_tlm_cal_vec_y_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_fss0_tlm_cal_vec_y_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_fss0_tlm_cal_vec_y_bits >> 52) & 2047)))))'
      adcs_fss0_tlm_cal_vec_z:
        value: '((adcs_fss0_tlm_cal_vec_z_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_fss0_tlm_cal_vec_z_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_fss0_tlm_cal_vec_z_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_fss0_tlm_cal_vec_z_bits >> 52) & 2047)))))'
  wod_adcs_mag0_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: adcs_mag0_tlm_cal_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_mag0_tlm_cal_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_mag0_tlm_cal_vec_x
        type: f8
        doc: Calibrated magnetic field vector X (uT)
      - id: adcs_mag0_tlm_cal_vec_y
        type: f8
        doc: Calibrated magnetic field vector Y (uT)
      - id: adcs_mag0_tlm_cal_vec_z
        type: f8
        doc: Calibrated magnetic field vector Z (uT)
      - id: adcs_mag0_tlm_cal_is_valid
        type: b1
        doc: Calibrated measurement valid flag
      - id: adcs_mag0_tlm_cal_is_best
        type: b1
        doc: Best sensor for estimators flag
      - id: adcs_mag0_tlm_raw_secs
        type: b32
        doc: Timestamp integer seconds
      - id: adcs_mag0_tlm_raw_nsecs
        type: b32
        doc: Timestamp nanoseconds fraction
      - id: adcs_mag0_tlm_raw_vec_x_bits
        type: b64
        doc: Raw magnetic field vector X (uT)
      - id: adcs_mag0_tlm_raw_vec_y_bits
        type: b64
        doc: Raw magnetic field vector Y (uT)
      - id: adcs_mag0_tlm_raw_vec_z_bits
        type: b64
        doc: Raw magnetic field vector Z (uT)
      - id: adcs_mag0_tlm_raw_is_valid
        type: b1
        doc: Raw measurement valid flag
      - id: adcs_mag0_tlm_health_mcu_temp_bits
        type: b64
        doc: MCU temperature (C)
      - id: adcs_mag0_tlm_health_mcu_current_bits
        type: b64
        doc: MCU current (A)
      - id: adcs_mag0_tlm_health_mcu_voltage_bits
        type: b32
        doc: MCU supply voltage (V)
      - id: adcs_mag0_tlm_health_primary_temp_bits
        type: b64
        doc: Primary detector temperature (C)
      - id: adcs_mag0_tlm_health_red_temp_bits
        type: b64
        doc: Redundant detector temperature (C)
    instances:
      adcs_mag0_tlm_raw_vec_x:
        value: '((adcs_mag0_tlm_raw_vec_x_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_raw_vec_x_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_mag0_tlm_raw_vec_x_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_raw_vec_x_bits >> 52) & 2047)))))'
      adcs_mag0_tlm_raw_vec_y:
        value: '((adcs_mag0_tlm_raw_vec_y_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_raw_vec_y_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_mag0_tlm_raw_vec_y_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_raw_vec_y_bits >> 52) & 2047)))))'
      adcs_mag0_tlm_raw_vec_z:
        value: '((adcs_mag0_tlm_raw_vec_z_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047)
          == 0 ? 0.0 : (((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_raw_vec_z_bits & 4503599627370495)
          / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047) - 1023)) : (1.0 + (adcs_mag0_tlm_raw_vec_z_bits
          & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_raw_vec_z_bits >> 52) & 2047)))))'
      adcs_mag0_tlm_health_mcu_temp:
        value: '((adcs_mag0_tlm_health_mcu_temp_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_mcu_temp_bits >>
          52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_mcu_temp_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_mcu_temp_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_mcu_temp_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_mcu_temp_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_mcu_temp_bits
          >> 52) & 2047)))))'
      adcs_mag0_tlm_health_mcu_current:
        value: '((adcs_mag0_tlm_health_mcu_current_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_mcu_current_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_mcu_current_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_mcu_current_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_mcu_current_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_mcu_current_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_mcu_current_bits
          >> 52) & 2047)))))'
      adcs_mag0_tlm_health_mcu_voltage:
        value: '((adcs_mag0_tlm_health_mcu_voltage_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_mcu_voltage_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_mag0_tlm_health_mcu_voltage_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_mag0_tlm_health_mcu_voltage_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_mag0_tlm_health_mcu_voltage_bits >> 23) & 255) - 127)) : (1.0 + (adcs_mag0_tlm_health_mcu_voltage_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_mag0_tlm_health_mcu_voltage_bits >> 23) & 255)))))'
      adcs_mag0_tlm_health_primary_temp:
        value: '((adcs_mag0_tlm_health_primary_temp_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_primary_temp_bits
          >> 52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_primary_temp_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_primary_temp_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_primary_temp_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_primary_temp_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_primary_temp_bits
          >> 52) & 2047)))))'
      adcs_mag0_tlm_health_red_temp:
        value: '((adcs_mag0_tlm_health_red_temp_bits >> 63) == 1 ? -1.0 : 1.0) * (((adcs_mag0_tlm_health_red_temp_bits >>
          52) & 2047) == 0 ? 0.0 : (((adcs_mag0_tlm_health_red_temp_bits >> 52) & 2047) >= 1023 ? (1.0 + (adcs_mag0_tlm_health_red_temp_bits
          & 4503599627370495) / 4503599627370496.0) * (1 << (((adcs_mag0_tlm_health_red_temp_bits >> 52) & 2047) - 1023))
          : (1.0 + (adcs_mag0_tlm_health_red_temp_bits & 4503599627370495) / 4503599627370496.0) / (1 << (1023 - ((adcs_mag0_tlm_health_red_temp_bits
          >> 52) & 2047)))))'
  wod_adcs_gyro0_tlm_packet:
    seq:
      - id: tm_time_p_tm_sec
        type: u1
      - id: tm_time_p_tm_min
        type: u1
      - id: tm_time_p_tm_hour
        type: u1
      - id: tm_time_p_tm_mday
        type: u1
      - id: tm_time_p_tm_mon
        type: u1
      - id: tm_time_p_tm_year
        type: u2
      - id: tm_time_p_tm_wday
        type: u1
      - id: tm_time_p_tm_yday
        type: u1
      - id: tm_time_p_tm_isdst
        type: u1
        enum: dts_t
      - id: adcs_gyro0_tlm_raw_secs
        type: u4
        doc: Timestamp integer seconds
      - id: adcs_gyro0_tlm_raw_nsecs
        type: u4
        doc: Timestamp nanoseconds fraction
      - id: adcs_gyro0_tlm_raw_gyro0_rate_x
        type: f4
        doc: GYR0 raw angular rate X (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro0_rate_y
        type: f4
        doc: GYR0 raw angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro0_rate_z
        type: f4
        doc: GYR0 raw angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro1_rate_x
        type: f4
        doc: GYR1 raw angular rate X (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro1_rate_y
        type: f4
        doc: GYR1 raw angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro1_rate_z
        type: f4
        doc: GYR1 raw angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_raw_gyro0_is_valid
        type: b1
        doc: GYR0 raw measurement valid flag
      - id: adcs_gyro0_tlm_raw_gyro1_is_valid
        type: b1
        doc: GYR1 raw measurement valid flag
      - id: adcs_gyro0_tlm_cal_secs
        type: b32
        doc: Timestamp integer seconds
      - id: adcs_gyro0_tlm_cal_nsecs
        type: b32
        doc: Timestamp nanoseconds fraction
      - id: adcs_gyro0_tlm_cal_gyro0_rate_x_bits
        type: b32
        doc: GYR0 calibrated angular rate X (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro0_rate_y_bits
        type: b32
        doc: GYR0 calibrated angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro0_rate_z_bits
        type: b32
        doc: GYR0 calibrated angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro1_rate_x_bits
        type: b32
        doc: GYR1 calibrated angular rate X (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro1_rate_y_bits
        type: b32
        doc: GYR1 calibrated angular rate Y (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro1_rate_z_bits
        type: b32
        doc: GYR1 calibrated angular rate Z (deg/s)
      - id: adcs_gyro0_tlm_cal_gyro0_is_valid
        type: b1
        doc: GYR0 calibrated measurement valid flag
      - id: adcs_gyro0_tlm_cal_gyro1_is_valid
        type: b1
        doc: GYR1 calibrated measurement valid flag
    instances:
      adcs_gyro0_tlm_cal_gyro0_rate_x:
        value: '((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro0_rate_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro0_rate_x_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro0_rate_y:
        value: '((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro0_rate_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro0_rate_y_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro0_rate_z:
        value: '((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro0_rate_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro0_rate_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro0_rate_z_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro1_rate_x:
        value: '((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro1_rate_x_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_x_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_x_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro1_rate_x_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro1_rate_y:
        value: '((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro1_rate_y_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_y_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_y_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro1_rate_y_bits >> 23) & 255)))))'
      adcs_gyro0_tlm_cal_gyro1_rate_z:
        value: '((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 31) == 1 ? -1.0 : 1.0) * (((adcs_gyro0_tlm_cal_gyro1_rate_z_bits
          >> 23) & 255) == 0 ? 0.0 : (((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 23) & 255) >= 127 ? (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_z_bits
          & 8388607) / 8388608.0) * (1 << (((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 23) & 255) - 127)) : (1.0 + (adcs_gyro0_tlm_cal_gyro1_rate_z_bits
          & 8388607) / 8388608.0) / (1 << (127 - ((adcs_gyro0_tlm_cal_gyro1_rate_z_bits >> 23) & 255)))))'
enums:
  adcs_axis_select:
    0: not_used
    1: pos_x
    2: neg_x
    3: pos_y
    4: neg_y
    5: pos_z
    6: neg_z
    7: thd_a
    8: thd_b
    9: thd_c
    10: thd_d
    11: pmd_a
    12: pmd_b
    13: pmd_c
    14: pmd_d
    15: skew
  adcs_con_mode:
    0: none
    1: bdot
    2: yspin
    3: bdot_3
    4: detumble
    5: sun_yspin
    6: zspin
    7: sun_zspin
    8: ggboom
    9: ggsun
    10: ywheel_init
    11: ywheel
    12: xyzwheel
    13: sun_track
    14: tgt_track
    15: tgt_steer
    16: gnd_track
    17: irc_track
    18: moon_track
    19: sat_track
    20: yaw_sun
    21: yaw_target
    22: roll_sun
    23: roll_target
    24: yaw_target_best
    25: fmc_target
    26: yaw_sun_spin
    27: sun_detumble
    28: astro_steer
    29: sun_payload
    50: stop_rw
    51: hxyz_rw
    100: user
  adcs_ctrl_mode:
    0: no_control
    1: rate_estimation
    2: safe_detumbling
    3: detumbling
    4: y_spin
    5: z_spin
    6: y_sun_spin
    7: z_sun_spin
    8: y_momentum
    9: full_wheel_momentum
    10: sun_tracking
    11: full_ekf
  adcs_est_mode:
    0: none
    1: gyro
    2: mag_rkf
    3: pitch_rkf
    4: triad
    5: full_ekf
    6: gyro_ekf
    100: user
  adcs_fmc_stage:
    0: inactive
    1: waiting
    2: prepare
    3: initial_pitch
    4: rw_ramp_up
    5: scan
    6: rw_ramp_down
    7: stopping
    8: ended
  adcs_mtq_polarity:
    0: 'off'
    1: positive
    2: negative
  adcs_op_mode:
    0: manual
    1: auto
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
  adcs_rwl_fail_id:
    0: none
    1: rwl_0
    2: rwl_1
    3: rwl_2
    4: rwl_3
  adcs_rwl_scheme:
    0: no_wheels
    1: ymomentum
    2: xyz
    3: pyramid
    4: tetrahedral
  adcs_vec_select:
    0: mag
    1: fss
    2: css
    3: hss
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
  fss_capture_result:
    0: startup
    1: pending
    2: success
    3: timeout
    4: sram_error
    5: success_flipped
  fss_detect_result:
    0: startup
    1: no_detect
    2: pending
    6: not_found
    7: sun_found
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
  power_charging_state:
    0: charging
    1: discharging
  power_status:
    0: critical
    1: low
    2: nominal
    3: high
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
  subsys_policy:
    0: 'off'
    1: 'on'
    2: overridden
  time_src_t:
    0: gnss_assisted_rtc
    1: gnss_only
    2: uptime
