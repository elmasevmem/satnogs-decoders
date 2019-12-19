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
  :field pid: ax25_frame.payload.pid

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
        #???? Don't know how to set this up.
         # switch-on: ax25_header.ctl & 0x13
         # cases:
           # 0x00: beacon_frame
           # 0x01: tm_frame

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
