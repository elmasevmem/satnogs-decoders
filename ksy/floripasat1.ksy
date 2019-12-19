---
meta:
  id: floripasat1
  title: FloripaSat-1 Telemetry Decoder
  endian: be
doc-ref: 'https://floripasat.ufsc.br/communication-info/'
doc: |
  :field dest_callsign: ax25_frame.ax25_header.dest_callsign_raw.callsign_ror.callsign
  :field src_callsign: ax25_frame.ax25_header.src_callsign_raw.callsign_ror.callsign
  :field src_ssid: ax25_frame.ax25_header.src_ssid_raw.ssid
  :field dest_ssid: ax25_frame.ax25_header.dest_ssid_raw.ssid
  :field ctl: ax25_frame.ax25_header.ctl
  :field pid: ax25_frame.ax25_header.pid
  :field satid: ax25_frame.payload.satid
  :field packet_flags: ax25_frame.payload.tm_payload.packet_flags
  :field reset_counter: ax25_frame.payload.tm_payload.reset_counter
  :field reset_cause: ax25_frame.payload.tm_payload.reset_cause
  :field clock_fault_flags: ax25_frame.payload.tm_payload.clock_fault_flags
  :field test_module_flags: ax25_frame.payload.tm_payload.test_module_flags
  :field imu_status: ax25_frame.payload.tm_payload.imu_status
  :field usd_status: ax25_frame.payload.tm_payload.usd_status
  :field rush_status: ax25_frame.payload.tm_payload.rush_status
  :field eps_status: ax25_frame.payload.tm_payload.eps_status
  :field antenna_status: ax25_frame.payload.tm_payload.antenna_status
  :field imu_1_accel_x: ax25_frame.payload.tm_payload.imu_1_accel_x
  :field imu_1_accel_y: ax25_frame.payload.tm_payload.imu_1_accel_y
  :field imu_1_accel_z: ax25_frame.payload.tm_payload.imu_1_accel_z
  :field imu_1_gyro_x: ax25_frame.payload.tm_payload.imu_1_gyro_x
  :field imu_1_gyro_y: ax25_frame.payload.tm_payload.imu_1_gyro_y
  :field imu_1_gyro_z: ax25_frame.payload.tm_payload.imu_1_gyro_z
  :field imu_2_accel_x: ax25_frame.payload.tm_payload.imu_2_accel_x
  :field imu_2_accel_y: ax25_frame.payload.tm_payload.imu_2_accel_y
  :field imu_2_accel_z: ax25_frame.payload.tm_payload.imu_2_accel_z
  :field imu_2_gyro_x: ax25_frame.payload.tm_payload.imu_2_gyro_x
  :field imu_2_gyro_y: ax25_frame.payload.tm_payload.imu_2_gyro_y
  :field imu_2_gyro_z: ax25_frame.payload.tm_payload.imu_2_gyro_z
  :field msp_temperature: ax25_frame.payload.tm_payload.msp_temperature
  :field supply_voltage: ax25_frame.payload.tm_payload.supply_voltage
  :field supply_current: ax25_frame.payload.tm_payload.supply_current
  :field system_time_sec: ax25_frame.payload.tm_payload.system_time_sec
  :field system_time_min: ax25_frame.payload.tm_payload.system_time_min
  :field system_time_hou: ax25_frame.payload.tm_payload.system_time_hou
  :field solar_current_1: ax25_frame.payload.tm_payload.solar_current_1
  :field solar_current_2: ax25_frame.payload.tm_payload.solar_current_2
  :field solar_current_3: ax25_frame.payload.tm_payload.solar_current_3
  :field solar_current_4: ax25_frame.payload.tm_payload.solar_current_4
  :field solar_current_5: ax25_frame.payload.tm_payload.solar_current_5
  :field solar_current_6: ax25_frame.payload.tm_payload.solar_current_6
  :field solar_voltage_1: ax25_frame.payload.tm_payload.solar_voltage_1
  :field solar_voltage_2: ax25_frame.payload.tm_payload.solar_voltage_2
  :field solar_voltage_3: ax25_frame.payload.tm_payload.solar_voltage_3
  :field boost_voltage: ax25_frame.payload.tm_payload.boost_voltage
  :field main_power_voltage: ax25_frame.payload.tm_payload.main_power_voltage
  :field beacon_eps_current: ax25_frame.payload.tm_payload.beacon_eps_current
  :field adc_temperature: ax25_frame.payload.tm_payload.adc_temperature
  :field bat_average_current: ax25_frame.payload.tm_payload.bat_average_current
  :field bat_temperature: ax25_frame.payload.tm_payload.bat_temperature
  :field bat1_voltage: ax25_frame.payload.tm_payload.bat1_voltage
  :field bat2_voltage: ax25_frame.payload.tm_payload.bat2_voltage
  :field bat_current: ax25_frame.payload.tm_payload.bat_current
  :field bat_accumulated_current: ax25_frame.payload.tm_payload.bat_accumulated_current
  :field protection_register: ax25_frame.payload.tm_payload.protection_register
  :field status_register: ax25_frame.payload.tm_payload.status_register
  :field cycle_counter_register: ax25_frame.payload.tm_payload.cycle_counter_register
  :field active_absolute_capacity: ax25_frame.payload.tm_payload.active_absolute_capacity
  :field standby_absolute_capacity: ax25_frame.payload.tm_payload.standby_absolute_capacity
  :field active_relative_capacity: ax25_frame.payload.tm_payload.active_relative_capacity
  :field standby_relative_capacity: ax25_frame.payload.tm_payload.standby_relative_capacity
  :field rtd_measurement_1: ax25_frame.payload.tm_payload.rtd_measurement_1
  :field rtd_measurement_2: ax25_frame.payload.tm_payload.rtd_measurement_2
  :field rtd_measurement_3: ax25_frame.payload.tm_payload.rtd_measurement_3
  :field rtd_measurement_4: ax25_frame.payload.tm_payload.rtd_measurement_4
  :field rtd_measurement_5: ax25_frame.payload.tm_payload.rtd_measurement_5
  :field rtd_measurement_6: ax25_frame.payload.tm_payload.rtd_measurement_6
  :field rtd_measurement_7: ax25_frame.payload.tm_payload.rtd_measurement_7
  :field eps_scheduler_status: ax25_frame.payload.tm_payload.eps_scheduler_status
  :field frame_check_sequence: ax25_frame.ax25_tail.frame_check_sequence
  :field flag: ax25_frame.ax25_tail.flag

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
        type: floripasat1_payload
      - id: ax25_tail
        type: ax25_tail

  ax25_header:
    seq:
      - id: preamble
        contents: [0xaa, 0xaa, 0xaa, 0xaa]
      - id: sync_word
        contents: [0x5d, 0xe6, 0x2a, 0x7e]
      - id: flag
        contents: [0x7e]
      - id: dest_callsign_raw
        type: callsign_raw
      - id: dest_ssid_raw
        type: ssid_mask
      - id: src_callsign_raw
        type: callsign_raw
      - id: src_ssid_raw
        type: ssid_mask
      - id: ctl
        contents: [0x03]
      - id: pid
        contents: [0xf0]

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

  floripasat1_payload:
    seq:
      - id: satid
        type: str
        size: 10
        encoding: ASCII
      - id: tm_payload
        type: tm_frame

  tm_frame:
    seq:
      - id: packet_flags
        type: u2
      - id: reset_counter
        type: u4
      - id: reset_cause
        type: u1
      - id: clock_fault_flags
        type: u1
      - id: test_module_flags
        type: u1
      - id: imu_status
        type: b1
      - id: usd_status
        type: b1
      - id: rush_status
        type: b1
      - id: eps_status
        type: b1
      - id: antenna_status
        type: b1
      - id: imu_1_accel_x
        type: f8
      - id: imu_1_accel_y
        type: f8
      - id: imu_1_accel_z
        type: f8
      - id: imu_1_gyro_x
        type: f8
      - id: imu_1_gyro_y
        type: f8
      - id: imu_1_gyro_z
        type: f8
      - id: imu_2_accel_x
        type: f8
      - id: imu_2_accel_y
        type: f8
      - id: imu_2_accel_z
        type: f8
      - id: imu_2_gyro_x
        type: f8
      - id: imu_2_gyro_y
        type: f8
      - id: imu_2_gyro_z
        type: f8
      - id: msp_temperature
        type: f8
      - id: supply_voltage
        type: f8
      - id: supply_current
        type: f8
      - id: system_time_sec
        type: u1
      - id: system_time_min
        type: u1
      - id: system_time_hou
        type: u2
      - id: solar_current_1
        type: f8
      - id: solar_current_2
        type: f8
      - id: solar_current_3
        type: f8
      - id: solar_current_4
        type: f8
      - id: solar_current_5
        type: f8
      - id: solar_current_6
        type: f8
      - id: solar_voltage_1
        type: f8
      - id: solar_voltage_2
        type: f8
      - id: solar_voltage_3
        type: f8
      - id: boost_voltage
        type: f8
      - id: main_power_voltage
        type: f8
      - id: beacon_eps_current
        type: f8
      - id: adc_temperature
        type: f8
      - id: bat_average_current
        type: f8
      - id: bat_temperature
        type: f8
      - id: bat1_voltage
        type: f8
      - id: bat2_voltage
        type: f8
      - id: bat_current
        type: f8
      - id: bat_accumulated_current
        type: f8
      - id: protection_register
        type: u1
      - id: status_register
        type: u1
      - id: cycle_counter_register
        type: u2
      - id: active_absolute_capacity
        type: f8
      - id: standby_absolute_capacity
        type: f8
      - id: active_relative_capacity
        type: f8
      - id: standby_relative_capacity
        type: f8
      - id: rtd_measurement_1
        type: f8
      - id: rtd_measurement_2
        type: f8
      - id: rtd_measurement_3
        type: f8
      - id: rtd_measurement_4
        type: f8
      - id: rtd_measurement_5
        type: f8
      - id: rtd_measurement_6
        type: f8
      - id: rtd_measurement_7
        type: f8
      - id: eps_scheduler_status
        type: u1

  beacon_frame:
    seq:
      - id: bat1_voltage
        type: f8
      - id: bat2_voltage
        type: f8
      - id: bat1_temp
        type: f8
      - id: bat2_temp
        type: f8
      - id: bat_charge
        type: f8
      - id: solar_current_1
        type: f8
      - id: solar_current_2
        type: f8
      - id: solar_current_3
        type: f8
      - id: solar_current_4
        type: f8
      - id: solar_current_5
        type: f8
      - id: solar_current_6
        type: f8
      - id: solar_voltage_1
        type: f8
      - id: solar_voltage_2
        type: f8
      - id: solar_voltage_3
        type: f8
      - id: imu_accel_x
        type: f8
      - id: imu_accel_y
        type: f8
      - id: imu_accel_z
        type: f8
      - id: imu_gyro_x
        type: f8
      - id: imu_gyro_y
        type: f8
      - id: imu_gyro_z
        type: f8
      - id: system_time_sec
        type: u1
      - id: system_time_min
        type: u1
      - id: system_time_hou
        type: u1
      - id: obdh_resets
        type: u2
      - id: energy_level
        type: u1
      - id: imu_status
        type: b1
      - id: usd_status
        type: b1
      - id: rush_status
        type: b1
      - id: eps_status
        type: b1
      - id: antenna_status
        type: b1
      - id: type_last_pkt
        type: u1

  ax25_tail:
    seq:
      - id: frame_check_sequence
        size: 2
      - id: flag
        contents: [0x7e]
