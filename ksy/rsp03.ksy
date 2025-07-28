---
meta:
  id: rsp03
  title: RSP-03 GMSK decoder
  endian: le
doc-ref: "https://rsp03.rymansat.com/assets/pdfs/RSP-03_HK_Beacon_Format(JP)_Rev1R0.pdf"
# 2025-08-03, <czh00361 or JS1YOY>
doc: |
  :field dest_callsign: ax25_frame.ax25_header.dest_callsign_raw.callsign_ror.callsign
  :field src_callsign: ax25_frame.ax25_header.src_callsign_raw.callsign_ror.callsign
  :field src_ssid: ax25_frame.ax25_header.src_ssid_raw.ssid
  :field dest_ssid: ax25_frame.ax25_header.dest_ssid_raw.ssid
  :field ctl: ax25_frame.ax25_header.ctl
  :field pid: ax25_frame.ax25_header.pid
  :field no001_header: ax25_frame.payload.no001_header
  :field no002_time: ax25_frame.payload.no002_time
  :field no003_time: ax25_frame.payload.no003_time
  :field beacon_type: ax25_frame.payload.no004_packet_type.type_check.beacon_type

  :field no005_telemetry_id: ax25_frame.payload.no004_packet_type.type_check.no005_telemetry_id
  :field no006_cobc_boot_count: ax25_frame.payload.no004_packet_type.type_check.no006_cobc_boot_count
  :field no007_cobc_elapsed_time: ax25_frame.payload.no004_packet_type.type_check.no007_cobc_elapsed_time
  :field no008_satellite_system_time: ax25_frame.payload.no004_packet_type.type_check.no008_satellite_system_time
  :field no009_cobc_temperature: ax25_frame.payload.no004_packet_type.type_check.no009_cobc_temperature
  :field no010_satellite_operation_mode: ax25_frame.payload.no004_packet_type.type_check.no010_satellite_operation_mode
  :field no011_antenna_deployment_status: ax25_frame.payload.no004_packet_type.type_check.no011_antenna_deployment_status
  :field no012_uplink_command_reception_count: ax25_frame.payload.no004_packet_type.type_check.no012_uplink_command_reception_count
  :field no013_cobc_temperature_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no013_cobc_temperature_upper_limit_exceed_count
  :field no014_cobc_temperature_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no014_cobc_temperature_lower_limit_exceed_count
  :field no015_cobc_voltage_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no015_cobc_voltage_upper_limit_exceed_count
  :field no016_cobc_voltage_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no016_cobc_voltage_lower_limit_exceed_count
  :field no017_cobc_current_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no017_cobc_current_upper_limit_exceed_count
  :field no018_cobc_current_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no018_cobc_current_lower_limit_exceed_count
  :field no019_main_radio_temperature_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no019_main_radio_temperature_upper_limit_exceed_count
  :field no020_main_radio_temperature_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no020_main_radio_temperature_lower_limit_exceed_count
  :field no021_main_radio_voltage_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no021_main_radio_voltage_upper_limit_exceed_count
  :field no022_main_radio_voltage_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no022_main_radio_voltage_lower_limit_exceed_count
  :field no023_main_radio_current_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no023_main_radio_current_upper_limit_exceed_count
  :field no024_main_radio_current_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no024_main_radio_current_lower_limit_exceed_count
  :field no025_sub_radio_temperature_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no025_sub_radio_temperature_upper_limit_exceed_count
  :field no026_sub_radio_temperature_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no026_sub_radio_temperature_lower_limit_exceed_count
  :field no027_sub_radio_voltage_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no027_sub_radio_voltage_upper_limit_exceed_count
  :field no028_sub_radio_voltage_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no028_sub_radio_voltage_lower_limit_exceed_count
  :field no029_sub_radio_current_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no029_sub_radio_current_upper_limit_exceed_count
  :field no030_sub_radio_current_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no030_sub_radio_current_lower_limit_exceed_count
  :field no031_aobc_temperature_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no031_aobc_temperature_upper_limit_exceed_count
  :field no032_aobc_temperature_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no032_aobc_temperature_lower_limit_exceed_count
  :field no033_aobc_voltage_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no033_aobc_voltage_upper_limit_exceed_count
  :field no034_aobc_voltage_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no034_aobc_voltage_lower_limit_exceed_count
  :field no035_aobc_current_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no035_aobc_current_upper_limit_exceed_count
  :field no036_aobc_current_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no036_aobc_current_lower_limit_exceed_count
  :field no037_mobc_temperature_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no037_mobc_temperature_upper_limit_exceed_count
  :field no038_mobc_temperature_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no038_mobc_temperature_lower_limit_exceed_count
  :field no039_mobc_voltage_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no039_mobc_voltage_upper_limit_exceed_count
  :field no040_mobc_voltage_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no040_mobc_voltage_lower_limit_exceed_count
  :field no041_mobc_current_upper_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no041_mobc_current_upper_limit_exceed_count
  :field no042_mobc_current_lower_limit_exceed_count: ax25_frame.payload.no004_packet_type.type_check.no042_mobc_current_lower_limit_exceed_count
  :field no043_magnetic_torque_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no043_magnetic_torque_consumption_current
  :field no044_reaction_wheel_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no044_reaction_wheel_consumption_current
  :field no045_antenna_deployment_heater_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no045_antenna_deployment_heater_consumption_current
  :field no046_main_radio_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no046_main_radio_consumption_current
  :field no047_sub_radio_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no047_sub_radio_consumption_current
  :field no048_mobc_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no048_mobc_consumption_current
  :field no049_cobc_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no049_cobc_consumption_current
  :field no050_aobc_consumption_current: ax25_frame.payload.no004_packet_type.type_check.no050_aobc_consumption_current
  :field no051_5v_bus_voltage: ax25_frame.payload.no004_packet_type.type_check.no051_5v_bus_voltage
  :field no052_33v_line_voltage: ax25_frame.payload.no004_packet_type.type_check.no052_33v_line_voltage
  :field no053_bus_current: ax25_frame.payload.no004_packet_type.type_check.no053_bus_current
  :field no054_sap_z_face_voltage: ax25_frame.payload.no004_packet_type.type_check.no054_sap_z_face_voltage
  :field no055_sap_z_face_temperature: ax25_frame.payload.no004_packet_type.type_check.no055_sap_z_face_temperature
  :field no056_sap__z_face_voltage: ax25_frame.payload.no004_packet_type.type_check.no056_sap__z_face_voltage
  :field no057_sap__z_face_temperature: ax25_frame.payload.no004_packet_type.type_check.no057_sap__z_face_temperature
  :field no058_sap_y_face_voltage: ax25_frame.payload.no004_packet_type.type_check.no058_sap_y_face_voltage
  :field no059_sap_y_face_temperature: ax25_frame.payload.no004_packet_type.type_check.no059_sap_y_face_temperature
  :field no060_sap__x_face_voltage: ax25_frame.payload.no004_packet_type.type_check.no060_sap__x_face_voltage
  :field no061_sap__x_face_temperature: ax25_frame.payload.no004_packet_type.type_check.no061_sap__x_face_temperature
  :field no062_sap__y_face_voltage: ax25_frame.payload.no004_packet_type.type_check.no062_sap__y_face_voltage
  :field no063_sap__y_face_temperature: ax25_frame.payload.no004_packet_type.type_check.no063_sap__y_face_temperature
  :field no064_sap_z_face_current: ax25_frame.payload.no004_packet_type.type_check.no064_sap_z_face_current
  :field no065_sap__z_face_current: ax25_frame.payload.no004_packet_type.type_check.no065_sap__z_face_current
  :field no066_sap_y_face_current: ax25_frame.payload.no004_packet_type.type_check.no066_sap_y_face_current
  :field no067_sap__x_face_current: ax25_frame.payload.no004_packet_type.type_check.no067_sap__x_face_current
  :field no068_sap__y_face_current: ax25_frame.payload.no004_packet_type.type_check.no068_sap__y_face_current
  :field no069_battery_1_output_voltage: ax25_frame.payload.no004_packet_type.type_check.no069_battery_1_output_voltage
  :field no070_battery_1_charging_current: ax25_frame.payload.no004_packet_type.type_check.no070_battery_1_charging_current
  :field no071_battery_1_discharging_current: ax25_frame.payload.no004_packet_type.type_check.no071_battery_1_discharging_current
  :field no072_battery_1_temperature: ax25_frame.payload.no004_packet_type.type_check.no072_battery_1_temperature
  :field no073_battery_1_cumulative_charge: ax25_frame.payload.no004_packet_type.type_check.no073_battery_1_cumulative_charge
  :field no074_battery_1_cumulative_discharge: ax25_frame.payload.no004_packet_type.type_check.no074_battery_1_cumulative_discharge
  :field no075_battery_2_output_voltage: ax25_frame.payload.no004_packet_type.type_check.no075_battery_2_output_voltage
  :field no076_battery_2_charging_current: ax25_frame.payload.no004_packet_type.type_check.no076_battery_2_charging_current
  :field no077_battery_2_discharging_current: ax25_frame.payload.no004_packet_type.type_check.no077_battery_2_discharging_current
  :field no078_battery_2_temperature: ax25_frame.payload.no004_packet_type.type_check.no078_battery_2_temperature
  :field no079_battery_2_cumulative_charge: ax25_frame.payload.no004_packet_type.type_check.no079_battery_2_cumulative_charge
  :field no080_battery_2_cumulative_discharge: ax25_frame.payload.no004_packet_type.type_check.no080_battery_2_cumulative_discharge
  :field no081_equipment_power_anomaly_status: ax25_frame.payload.no004_packet_type.type_check.no081_equipment_power_anomaly_status
  :field no082_equipment_power_status: ax25_frame.payload.no004_packet_type.type_check.no082_equipment_power_status
  :field no083_mppt_status: ax25_frame.payload.no004_packet_type.type_check.no083_mppt_status
  :field no084_battery_chargedischarge_controller_status: ax25_frame.payload.no004_packet_type.type_check.no084_battery_chargedischarge_controller_status
  :field no085_internal_equipment_communication_error_status: ax25_frame.payload.no004_packet_type.type_check.no085_internal_equipment_communication_error_status
  :field no086_main_radio_boot_count: ax25_frame.payload.no004_packet_type.type_check.no086_main_radio_boot_count
  :field no087_main_radio_elapsed_time: ax25_frame.payload.no004_packet_type.type_check.no087_main_radio_elapsed_time
  :field no088_main_radio_no_reception_time: ax25_frame.payload.no004_packet_type.type_check.no088_main_radio_no_reception_time
  :field no089_main_radio_rssi: ax25_frame.payload.no004_packet_type.type_check.no089_main_radio_rssi
  :field no090_main_radio_uplink_reception_counter: ax25_frame.payload.no004_packet_type.type_check.no090_main_radio_uplink_reception_counter
  :field no091_main_radio_uplink_modulation: ax25_frame.payload.no004_packet_type.type_check.no091_main_radio_uplink_modulation
  :field no092_main_radio_downlink_modulation: ax25_frame.payload.no004_packet_type.type_check.no092_main_radio_downlink_modulation
  :field no093_main_radio_downlink_protocol: ax25_frame.payload.no004_packet_type.type_check.no093_main_radio_downlink_protocol
  :field no094_main_radio_frequency_lock: ax25_frame.payload.no004_packet_type.type_check.no094_main_radio_frequency_lock
  :field no095_main_radio_pa_temperature: ax25_frame.payload.no004_packet_type.type_check.no095_main_radio_pa_temperature
  :field no096_main_radio_pa_current: ax25_frame.payload.no004_packet_type.type_check.no096_main_radio_pa_current
  :field no097_main_radio_mcu_temperature_: ax25_frame.payload.no004_packet_type.type_check.no097_main_radio_mcu_temperature_
  :field no098_sub_radio_boot_count: ax25_frame.payload.no004_packet_type.type_check.no098_sub_radio_boot_count
  :field no099_sub_radio_elapsed_time: ax25_frame.payload.no004_packet_type.type_check.no099_sub_radio_elapsed_time
  :field no100_sub_radio_no_reception_time: ax25_frame.payload.no004_packet_type.type_check.no100_sub_radio_no_reception_time
  :field no101_sub_radio_rssi: ax25_frame.payload.no004_packet_type.type_check.no101_sub_radio_rssi
  :field no102_sub_radio_uplink_reception_counter: ax25_frame.payload.no004_packet_type.type_check.no102_sub_radio_uplink_reception_counter
  :field no103_sub_radio_uplink_modulation: ax25_frame.payload.no004_packet_type.type_check.no103_sub_radio_uplink_modulation
  :field no104_sub_radio_downlink_modulation: ax25_frame.payload.no004_packet_type.type_check.no104_sub_radio_downlink_modulation
  :field no105_sub_radio_downlink_protocol: ax25_frame.payload.no004_packet_type.type_check.no105_sub_radio_downlink_protocol
  :field no106_sub_radio_frequency_lock: ax25_frame.payload.no004_packet_type.type_check.no106_sub_radio_frequency_lock
  :field no107_sub_radio_pa_temperature: ax25_frame.payload.no004_packet_type.type_check.no107_sub_radio_pa_temperature
  :field no108_sub_radio_pa_current: ax25_frame.payload.no004_packet_type.type_check.no108_sub_radio_pa_current
  :field no109_sub_radio_mcu_temperature: ax25_frame.payload.no004_packet_type.type_check.no109_sub_radio_mcu_temperature
  :field no005_telemetry_id: ax25_frame.payload.no004_packet_type.type_check.no005_telemetry_id
  :field no006_cobc_uptime_: ax25_frame.payload.no004_packet_type.type_check.no006_cobc_uptime_
  :field no007_satellite_system_time: ax25_frame.payload.no004_packet_type.type_check.no007_satellite_system_time
  :field no008_mission_command_execution_result: ax25_frame.payload.no004_packet_type.type_check.no008_mission_command_execution_result
  :field no009_mission_command_execution_result_details: ax25_frame.payload.no004_packet_type.type_check.no009_mission_command_execution_result_details
  :field no010_os_time_at_telemetry_generation: ax25_frame.payload.no004_packet_type.type_check.no010_os_time_at_telemetry_generation
  :field no011_system_time_at_telemetry_generation: ax25_frame.payload.no004_packet_type.type_check.no011_system_time_at_telemetry_generation
  :field no012_mobc_temperature: ax25_frame.payload.no004_packet_type.type_check.no012_mobc_temperature
  :field no013_composition_system_status: ax25_frame.payload.no004_packet_type.type_check.no013_composition_system_status
  :field no014_stt_status: ax25_frame.payload.no004_packet_type.type_check.no014_stt_status
  :field no015_right_ascension_last_acquired_by_stt: ax25_frame.payload.no004_packet_type.type_check.no015_right_ascension_last_acquired_by_stt
  :field no016_declination_last_acquired_by_stt: ax25_frame.payload.no004_packet_type.type_check.no016_declination_last_acquired_by_stt
  :field no017_roll_angle_last_acquired_by_stt: ax25_frame.payload.no004_packet_type.type_check.no017_roll_angle_last_acquired_by_stt
  :field no018_validity_of_acquired_coordinates: ax25_frame.payload.no004_packet_type.type_check.no018_validity_of_acquired_coordinates
  :field no019_image_capture_time: ax25_frame.payload.no004_packet_type.type_check.no019_image_capture_time
  :field no020_most_recent_command_id_1: ax25_frame.payload.no004_packet_type.type_check.no020_most_recent_command_id_1
  :field no021_most_recent_command_result_1: ax25_frame.payload.no004_packet_type.type_check.no021_most_recent_command_result_1
  :field no022_most_recent_command_result_detail_1: ax25_frame.payload.no004_packet_type.type_check.no022_most_recent_command_result_detail_1
  :field no023_most_recent_command_id_2: ax25_frame.payload.no004_packet_type.type_check.no023_most_recent_command_id_2
  :field no024_most_recent_command_result_2: ax25_frame.payload.no004_packet_type.type_check.no024_most_recent_command_result_2
  :field no025_most_recent_command_result_detail_2: ax25_frame.payload.no004_packet_type.type_check.no025_most_recent_command_result_detail_2
  :field no026_most_recent_command_id_3: ax25_frame.payload.no004_packet_type.type_check.no026_most_recent_command_id_3
  :field no027_most_recent_command_result_3: ax25_frame.payload.no004_packet_type.type_check.no027_most_recent_command_result_3
  :field no028_most_recent_command_result_detail_3: ax25_frame.payload.no004_packet_type.type_check.no028_most_recent_command_result_detail_3
  :field no005_telemetry_id: ax25_frame.payload.no004_packet_type.type_check.no005_telemetry_id
  :field no006_cobc_uptime: ax25_frame.payload.no004_packet_type.type_check.no006_cobc_uptime
  :field no007_satellite_system_time: ax25_frame.payload.no004_packet_type.type_check.no007_satellite_system_time
  :field no008_telemetry_type: ax25_frame.payload.no004_packet_type.type_check.no008_telemetry_type
  :field no009_attitude_control_mode: ax25_frame.payload.no004_packet_type.type_check.no009_attitude_control_mode
  :field no010_ground_packet_reception_count: ax25_frame.payload.no004_packet_type.type_check.no010_ground_packet_reception_count
  :field no011_x_axis_rw_mode: ax25_frame.payload.no004_packet_type.type_check.no011_x_axis_rw_mode
  :field no012_x_axis_rw_speed: ax25_frame.payload.no004_packet_type.type_check.no012_x_axis_rw_speed
  :field no013_x_axis_rw_status: ax25_frame.payload.no004_packet_type.type_check.no013_x_axis_rw_status
  :field no014_y_axis_rw_mode: ax25_frame.payload.no004_packet_type.type_check.no014_y_axis_rw_mode
  :field no015_y_axis_rw_speed: ax25_frame.payload.no004_packet_type.type_check.no015_y_axis_rw_speed
  :field no016_y_axis_rw_status: ax25_frame.payload.no004_packet_type.type_check.no016_y_axis_rw_status
  :field no017_z_axis_rw_mode: ax25_frame.payload.no004_packet_type.type_check.no017_z_axis_rw_mode
  :field no018_z_axis_rw_speed: ax25_frame.payload.no004_packet_type.type_check.no018_z_axis_rw_speed
  :field no019_z_axis_rw_status: ax25_frame.payload.no004_packet_type.type_check.no019_z_axis_rw_status
  :field no020_x_axis_mtq_mode: ax25_frame.payload.no004_packet_type.type_check.no020_x_axis_mtq_mode
  :field no021_x_axis_mtq_set_voltage: ax25_frame.payload.no004_packet_type.type_check.no021_x_axis_mtq_set_voltage
  :field no022_x_axis_mtq_status: ax25_frame.payload.no004_packet_type.type_check.no022_x_axis_mtq_status
  :field no023_y_axis_mtq_mode: ax25_frame.payload.no004_packet_type.type_check.no023_y_axis_mtq_mode
  :field no024_y_axis_mtq_set_voltage: ax25_frame.payload.no004_packet_type.type_check.no024_y_axis_mtq_set_voltage
  :field no025_y_axis_mtq_status: ax25_frame.payload.no004_packet_type.type_check.no025_y_axis_mtq_status
  :field no026_z_axis_mtq_mode: ax25_frame.payload.no004_packet_type.type_check.no026_z_axis_mtq_mode
  :field no027_z_axis_mtq_set_voltage: ax25_frame.payload.no004_packet_type.type_check.no027_z_axis_mtq_set_voltage
  :field no028_z_axis_mtq_status: ax25_frame.payload.no004_packet_type.type_check.no028_z_axis_mtq_status
  :field no029_imu1_x_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no029_imu1_x_axis_acceleration
  :field no030_imu1_y_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no030_imu1_y_axis_acceleration
  :field no031_imu1_z_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no031_imu1_z_axis_acceleration
  :field no032_imu1_x_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no032_imu1_x_axis_angular_velocity
  :field no033_imu1_y_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no033_imu1_y_axis_angular_velocity
  :field no034_imu1_z_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no034_imu1_z_axis_angular_velocity
  :field no035_imu1_x_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no035_imu1_x_axis_magnetic_field
  :field no036_imu1_y_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no036_imu1_y_axis_magnetic_field
  :field no037_imu1_z_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no037_imu1_z_axis_magnetic_field
  :field no038_imu1_temperature: ax25_frame.payload.no004_packet_type.type_check.no038_imu1_temperature
  :field no039_imu1_status: ax25_frame.payload.no004_packet_type.type_check.no039_imu1_status
  :field no040_imu2_x_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no040_imu2_x_axis_acceleration
  :field no041_imu2_y_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no041_imu2_y_axis_acceleration
  :field no042_imu2_z_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no042_imu2_z_axis_acceleration
  :field no043_imu2_x_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no043_imu2_x_axis_angular_velocity
  :field no044_imu2_y_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no044_imu2_y_axis_angular_velocity
  :field no045_imu2_z_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no045_imu2_z_axis_angular_velocity
  :field no046_imu2_x_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no046_imu2_x_axis_magnetic_field
  :field no047_imu2_y_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no047_imu2_y_axis_magnetic_field
  :field no048_imu2_z_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no048_imu2_z_axis_magnetic_field
  :field no049_imu2_temperature: ax25_frame.payload.no004_packet_type.type_check.no049_imu2_temperature
  :field no050_imu2_status: ax25_frame.payload.no004_packet_type.type_check.no050_imu2_status
  :field no051_imu3_x_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no051_imu3_x_axis_acceleration
  :field no052_imu3_y_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no052_imu3_y_axis_acceleration
  :field no053_imu3_z_axis_acceleration: ax25_frame.payload.no004_packet_type.type_check.no053_imu3_z_axis_acceleration
  :field no054_imu3_x_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no054_imu3_x_axis_angular_velocity
  :field no055_imu3_y_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no055_imu3_y_axis_angular_velocity
  :field no056_imu3_z_axis_angular_velocity: ax25_frame.payload.no004_packet_type.type_check.no056_imu3_z_axis_angular_velocity
  :field no057_imu3_x_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no057_imu3_x_axis_magnetic_field
  :field no058_imu3_y_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no058_imu3_y_axis_magnetic_field
  :field no059_imu3_z_axis_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no059_imu3_z_axis_magnetic_field
  :field no060_imu3_temperature: ax25_frame.payload.no004_packet_type.type_check.no060_imu3_temperature
  :field no061_imu3_status: ax25_frame.payload.no004_packet_type.type_check.no061_imu3_status
  :field no062_x_axis_rw_proportional_gain: ax25_frame.payload.no004_packet_type.type_check.no062_x_axis_rw_proportional_gain
  :field no063_x_axis_rw_derivative_gain: ax25_frame.payload.no004_packet_type.type_check.no063_x_axis_rw_derivative_gain
  :field no064_y_axis_rw_proportional_gain: ax25_frame.payload.no004_packet_type.type_check.no064_y_axis_rw_proportional_gain
  :field no065_y_axis_rw_derivative_gain: ax25_frame.payload.no004_packet_type.type_check.no065_y_axis_rw_derivative_gain
  :field no066_z_axis_rw_proportional_gain: ax25_frame.payload.no004_packet_type.type_check.no066_z_axis_rw_proportional_gain
  :field no067_z_axis_rw_derivative_gain: ax25_frame.payload.no004_packet_type.type_check.no067_z_axis_rw_derivative_gain
  :field no068_commissioning_runtime_: ax25_frame.payload.no004_packet_type.type_check.no068_commissioning_runtime_
  :field no069_imu_fault_detection_threshold: ax25_frame.payload.no004_packet_type.type_check.no069_imu_fault_detection_threshold
  :field no070_active_imu: ax25_frame.payload.no004_packet_type.type_check.no070_active_imu
  :field no071_bdot_control_voltage: ax25_frame.payload.no004_packet_type.type_check.no071_bdot_control_voltage
  :field no072_bdot_reference_magnetic_field: ax25_frame.payload.no004_packet_type.type_check.no072_bdot_reference_magnetic_field

seq:
  - id: ax25_frame
    type: ax25_frame

types:
  ax25_frame:
    seq:
      - id: ax25_header
        type: ax25_header
      - id: payload
        type: rsp03_payload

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
      - id: ctl
        type: u1
      - id: pid
        type: u1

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
            - '"JS1YOY"'
            - '"JS1YPA"'

  ssid_mask:
    seq:
      - id: ssid_mask
        type: u1
    instances:
      ssid:
        value: (ssid_mask & 0x1f) >> 1

  rsp03_payload:
    seq:
      - id: no001_header
        type: u4
        doc: "Header 5 u40 Always 0x0018AD8001,0x00184A8001,0x0018DF8001"
      - id: no001_header_1
        type: u1
      - id: no002_time
        type: u4
      - id: no003_time
        type: u2
      - id: no004_packet_type
        type: no004_packet_type_t

    types:
      no004_packet_type_t:
        seq:
          - id: type_check
            type:
              switch-on: packet_type
              cases:
                0x01: packet1
                0x02: packet2
                0x03: packet3

        instances:
          packet_type:
            type: u1

  packet1:
    seq:
    - id: no005_telemetry_id
      type: u2
    - id: no006_cobc_boot_count
      type: u4
    - id: no007_cobc_elapsed_time
      doc: sec
      type: u8
    - id: no008_satellite_system_time
      doc: ms
      type: u8
    - id: no009_cobc_temperature
      doc: mc
      type: s1
    - id: no010_satellite_operation_mode
      type: u1
    - id: no011_antenna_deployment_status
      type: u1
    - id: no012_uplink_command_reception_count
      type: u1
    - id: no013_cobc_temperature_upper_limit_exceed_count
      type: u1
    - id: no014_cobc_temperature_lower_limit_exceed_count
      type: u1
    - id: no015_cobc_voltage_upper_limit_exceed_count
      type: u1
    - id: no016_cobc_voltage_lower_limit_exceed_count
      type: u1
    - id: no017_cobc_current_upper_limit_exceed_count
      type: u1
    - id: no018_cobc_current_lower_limit_exceed_count
      type: u1
    - id: no019_main_radio_temperature_upper_limit_exceed_count
      type: u1
    - id: no020_main_radio_temperature_lower_limit_exceed_count
      type: u1
    - id: no021_main_radio_voltage_upper_limit_exceed_count
      type: u1
    - id: no022_main_radio_voltage_lower_limit_exceed_count
      type: u1
    - id: no023_main_radio_current_upper_limit_exceed_count
      type: u1
    - id: no024_main_radio_current_lower_limit_exceed_count
      type: u1
    - id: no025_sub_radio_temperature_upper_limit_exceed_count
      type: u1
    - id: no026_sub_radio_temperature_lower_limit_exceed_count
      type: u1
    - id: no027_sub_radio_voltage_upper_limit_exceed_count
      type: u1
    - id: no028_sub_radio_voltage_lower_limit_exceed_count
      type: u1
    - id: no029_sub_radio_current_upper_limit_exceed_count
      type: u1
    - id: no030_sub_radio_current_lower_limit_exceed_count
      type: u1
    - id: no031_aobc_temperature_upper_limit_exceed_count
      type: u1
    - id: no032_aobc_temperature_lower_limit_exceed_count
      type: u1
    - id: no033_aobc_voltage_upper_limit_exceed_count
      type: u1
    - id: no034_aobc_voltage_lower_limit_exceed_count
      type: u1
    - id: no035_aobc_current_upper_limit_exceed_count
      type: u1
    - id: no036_aobc_current_lower_limit_exceed_count
      type: u1
    - id: no037_mobc_temperature_upper_limit_exceed_count
      type: u1
    - id: no038_mobc_temperature_lower_limit_exceed_count
      type: u1
    - id: no039_mobc_voltage_upper_limit_exceed_count
      type: u1
    - id: no040_mobc_voltage_lower_limit_exceed_count
      type: u1
    - id: no041_mobc_current_upper_limit_exceed_count
      type: u1
    - id: no042_mobc_current_lower_limit_exceed_count
      type: u1
    - id: no043_magnetic_torque_consumption_current
      doc: ma
      type: u2
    - id: no044_reaction_wheel_consumption_current
      doc: ma
      type: u2
    - id: no045_antenna_deployment_heater_consumption_current
      doc: ma
      type: u2
    - id: no046_main_radio_consumption_current
      doc: ma
      type: u2
    - id: no047_sub_radio_consumption_current
      doc: ma
      type: u2
    - id: no048_mobc_consumption_current
      doc: ma
      type: u2
    - id: no049_cobc_consumption_current
      doc: ma
      type: u2
    - id: no050_aobc_consumption_current
      doc: ma
      type: u2
    - id: no051_5v_bus_voltage
      doc: mv
      type: u2
    - id: no052_33v_line_voltage
      type: u2
    - id: no053_bus_current
      doc: ma
      type: u2
    - id: no054_sap_z_face_voltage
      type: u2
    - id: no055_sap_z_face_temperature
      type: u2
    - id: no056_sap__z_face_voltage
      type: u2
    - id: no057_sap__z_face_temperature
      type: u2
    - id: no058_sap_y_face_voltage
      type: u2
    - id: no059_sap_y_face_temperature
      type: u2
    - id: no060_sap__x_face_voltage
      type: u2
    - id: no061_sap__x_face_temperature
      type: u2
    - id: no062_sap__y_face_voltage
      type: u2
    - id: no063_sap__y_face_temperature
      type: u2
    - id: no064_sap_z_face_current
      type: u2
    - id: no065_sap__z_face_current
      type: u2
    - id: no066_sap_y_face_current
      type: u2
    - id: no067_sap__x_face_current
      type: u2
    - id: no068_sap__y_face_current
      type: u2
    - id: no069_battery_1_output_voltage
      doc: mv
      type: u2
    - id: no070_battery_1_charging_current
      doc: ma
      type: u2
    - id: no071_battery_1_discharging_current
      doc: ma
      type: u2
    - id: no072_battery_1_temperature
      doc: mc
      type: u2
    - id: no073_battery_1_cumulative_charge
      doc: mah
      type: u4
    - id: no074_battery_1_cumulative_discharge
      doc: mah
      type: u4
    - id: no075_battery_2_output_voltage
      doc: mv
      type: u2
    - id: no076_battery_2_charging_current
      doc: ma
      type: u2
    - id: no077_battery_2_discharging_current
      doc: ma
      type: u2
    - id: no078_battery_2_temperature
      doc: mc
      type: u2
    - id: no079_battery_2_cumulative_charge
      doc: mah
      type: u4
    - id: no080_battery_2_cumulative_discharge
      doc: mah
      type: u4
    - id: no081_equipment_power_anomaly_status
      type: u1
    - id: no082_equipment_power_status
      type: u1
    - id: no083_mppt_status
      type: u1
    - id: no084_battery_chargedischarge_controller_status
      type: u1
    - id: no085_internal_equipment_communication_error_status
      type: u1
    - id: no086_main_radio_boot_count
      type: u1
    - id: no087_main_radio_elapsed_time
      doc: h
      type: u1
    - id: no088_main_radio_no_reception_time
      doc: h
      type: u1
    - id: no089_main_radio_rssi
      doc: dbm
      type: s1
    - id: no090_main_radio_uplink_reception_counter
      type: u1
    - id: no091_main_radio_uplink_modulation
      type: u1
    - id: no092_main_radio_downlink_modulation
      type: u1
    - id: no093_main_radio_downlink_protocol
      type: u1
    - id: no094_main_radio_frequency_lock
      type: u1
    - id: no095_main_radio_pa_temperature
      doc: mc
      type: s1
    - id: no096_main_radio_pa_current
      doc: ma
      type: u2
    - id: no097_main_radio_mcu_temperature_
      doc: mc
      type: s1
    - id: no098_sub_radio_boot_count
      type: u1
    - id: no099_sub_radio_elapsed_time
      doc: h
      type: u1
    - id: no100_sub_radio_no_reception_time
      doc: h
      type: u1
    - id: no101_sub_radio_rssi
      doc: dbm
      type: s1
    - id: no102_sub_radio_uplink_reception_counter
      type: u1
    - id: no103_sub_radio_uplink_modulation
      type: u1
    - id: no104_sub_radio_downlink_modulation
      type: u1
    - id: no105_sub_radio_downlink_protocol
      type: u1
    - id: no106_sub_radio_frequency_lock
      type: u1
    - id: no107_sub_radio_pa_temperature
      doc: mc
      type: s1
    - id: no108_sub_radio_pa_current
      doc: ma
      type: u2
    - id: no109_sub_radio_mcu_temperature
      doc: mc
      type: s1

    instances:
      beacon_type:
        value: '1'

  packet2:
    seq:
    - id: no005_telemetry_id
      type: u2
    - id: no006_cobc_uptime_
      doc: sec
      type: u8
    - id: no007_satellite_system_time
      doc: ms
      type: u8
    - id: no008_mission_command_execution_result
      type: u1
    - id: no009_mission_command_execution_result_details
      type: u2
    - id: no010_os_time_at_telemetry_generation
      doc: ms
      type: u8
    - id: no011_system_time_at_telemetry_generation
      doc: ms
      type: u8
    - id: no012_mobc_temperature
      doc: uc
      type: s1
    - id: no013_composition_system_status
      type: u1
    - id: no014_stt_status
      type: u1
    - id: no015_right_ascension_last_acquired_by_stt
      doc: deg
      type: u4
    - id: no016_declination_last_acquired_by_stt
      doc: deg
      type: u4
    - id: no017_roll_angle_last_acquired_by_stt
      doc: deg_s
      type: u4
    - id: no018_validity_of_acquired_coordinates
      type: u1
    - id: no019_image_capture_time
      doc: ms
      type: u8
    - id: no020_most_recent_command_id_1
      type: u1
    - id: no021_most_recent_command_result_1
      type: u1
    - id: no022_most_recent_command_result_detail_1
      type: u2
    - id: no023_most_recent_command_id_2
      type: u1
    - id: no024_most_recent_command_result_2
      type: u1
    - id: no025_most_recent_command_result_detail_2
      type: u2
    - id: no026_most_recent_command_id_3
      type: u1
    - id: no027_most_recent_command_result_3
      type: u1
    - id: no028_most_recent_command_result_detail_3
      type: u2

    instances:
      beacon_type:
        value: '2'


  packet3:
    seq:
    - id: no005_telemetry_id
      type: u2
    - id: no006_cobc_uptime
      doc: sec
      type: u8
    - id: no007_satellite_system_time
      doc: ms
      type: u8
    - id: no008_telemetry_type
      type: u1
    - id: no009_attitude_control_mode
      type: u1
    - id: no010_ground_packet_reception_count
      type: u2
    - id: no011_x_axis_rw_mode
      type: u1
    - id: no012_x_axis_rw_speed
      doc: rpm
      type: u4
    - id: no013_x_axis_rw_status
      type: u1
    - id: no014_y_axis_rw_mode
      type: u1
    - id: no015_y_axis_rw_speed
      doc: rpm
      type: u4
    - id: no016_y_axis_rw_status
      type: u1
    - id: no017_z_axis_rw_mode
      type: u1
    - id: no018_z_axis_rw_speed
      doc: rpm
      type: u4
    - id: no019_z_axis_rw_status
      type: u1
    - id: no020_x_axis_mtq_mode
      type: u1
    - id: no021_x_axis_mtq_set_voltage
      doc: mv
      type: u4
    - id: no022_x_axis_mtq_status
      type: u1
    - id: no023_y_axis_mtq_mode
      type: u1
    - id: no024_y_axis_mtq_set_voltage
      doc: mv
      type: u4
    - id: no025_y_axis_mtq_status
      type: u1
    - id: no026_z_axis_mtq_mode
      type: u1
    - id: no027_z_axis_mtq_set_voltage
      doc: mv
      type: u4
    - id: no028_z_axis_mtq_status
      type: u1
    - id: no029_imu1_x_axis_acceleration
      doc: g
      type: u4
    - id: no030_imu1_y_axis_acceleration
      doc: g
      type: u4
    - id: no031_imu1_z_axis_acceleration
      doc: g
      type: u4
    - id: no032_imu1_x_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no033_imu1_y_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no034_imu1_z_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no035_imu1_x_axis_magnetic_field
      doc: ut
      type: u4
    - id: no036_imu1_y_axis_magnetic_field
      doc: ut
      type: u4
    - id: no037_imu1_z_axis_magnetic_field
      doc: ut
      type: u4
    - id: no038_imu1_temperature
      doc: mc
      type: u4
    - id: no039_imu1_status
      type: u1
    - id: no040_imu2_x_axis_acceleration
      doc: g
      type: u4
    - id: no041_imu2_y_axis_acceleration
      doc: g
      type: u4
    - id: no042_imu2_z_axis_acceleration
      doc: g
      type: u4
    - id: no043_imu2_x_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no044_imu2_y_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no045_imu2_z_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no046_imu2_x_axis_magnetic_field
      doc: ut
      type: u4
    - id: no047_imu2_y_axis_magnetic_field
      doc: ut
      type: u4
    - id: no048_imu2_z_axis_magnetic_field
      doc: ut
      type: u4
    - id: no049_imu2_temperature
      doc: mc
      type: u4
    - id: no050_imu2_status
      type: u1
    - id: no051_imu3_x_axis_acceleration
      doc: g
      type: u4
    - id: no052_imu3_y_axis_acceleration
      doc: g
      type: u4
    - id: no053_imu3_z_axis_acceleration
      doc: g
      type: u4
    - id: no054_imu3_x_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no055_imu3_y_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no056_imu3_z_axis_angular_velocity
      doc: mdeg/s
      type: u4
    - id: no057_imu3_x_axis_magnetic_field
      doc: ut
      type: u4
    - id: no058_imu3_y_axis_magnetic_field
      doc: ut
      type: u4
    - id: no059_imu3_z_axis_magnetic_field
      doc: ut
      type: u4
    - id: no060_imu3_temperature
      doc: mc
      type: u4
    - id: no061_imu3_status
      type: u1
    - id: no062_x_axis_rw_proportional_gain
      type: u4
    - id: no063_x_axis_rw_derivative_gain
      type: u4
    - id: no064_y_axis_rw_proportional_gain
      type: u4
    - id: no065_y_axis_rw_derivative_gain
      type: u4
    - id: no066_z_axis_rw_proportional_gain
      type: u4
    - id: no067_z_axis_rw_derivative_gain
      type: u4
    - id: no068_commissioning_runtime_
      doc: s
      type: u4
    - id: no069_imu_fault_detection_threshold
      type: u4
    - id: no070_active_imu
      type: u1
    - id: no071_bdot_control_voltage
      doc: mv
      type: u4
    - id: no072_bdot_reference_magnetic_field
      doc: ut
      type: u4

    instances:
      beacon_type:
        value: '3'
