meta:
  id: norbi
  title: NORBI (NORBY) Telemetry Frame
  file-extension: norbi
  endian: le
  license: CC0-1.0
doc: |
  NORBI (also known as NORBY) is a 6U CubeSat developed by Siberian State
  University (SibSU), Russia. Launched September 28, 2020 on Soyuz-2-1b.
  Transmits LoRa telemetry on 436.525 MHz.
  NORAD ID: 46494
  References:
    - https://www.qsl.net/k/k4kdr//files/norby-specs-translated-english.pdf
    - https://github.com/4m1g0/tinygs-decoders/blob/master/ksy/norbi.ksy

  :field frame_number: payload.frame_number
  :field frame_generation_time: payload.frame_generation_time
  :field brk_title: payload.brk_title
  :field brk_number_active: payload.brk_number_active
  :field brk_restarts_count_active: payload.brk_restarts_count_active
  :field brk_current_mode_id: payload.brk_current_mode_id
  :field brk_transmitter_power_active: payload.brk_transmitter_power_active
  :field brk_temp_active: payload.brk_temp_active
  :field brk_voltage_offset_amplifier_active: payload.brk_voltage_offset_amplifier_active
  :field brk_last_received_packet_rssi_active: payload.brk_last_received_packet_rssi_active
  :field brk_last_received_packet_snr_active: payload.brk_last_received_packet_snr_active
  :field ms_temp: payload.ms_temp
  :field sop_altitude_glonass: payload.sop_altitude_glonass
  :field sop_latitude_glonass: payload.sop_latitude_glonass
  :field sop_longitude_glonass: payload.sop_longitude_glonass
  :field sop_magnetic_induction_module: payload.sop_magnetic_induction_module
  :field sop_mk_temp_dsg1: payload.sop_mk_temp_dsg1
  :field sop_mk_temp_dsg6: payload.sop_mk_temp_dsg6
  :field sop_board_temp: payload.sop_board_temp
  :field ses_median_panel_x_temp_positive: payload.ses_median_panel_x_temp_positive
  :field ses_median_panel_x_temp_negative: payload.ses_median_panel_x_temp_negative
  :field ses_charge_level_m_ah: payload.ses_charge_level_m_ah
  :field ses_total_charging_power: payload.ses_total_charging_power
  :field ses_total_generated_power: payload.ses_total_generated_power
  :field ses_total_power_load: payload.ses_total_power_load
  :field ses_median_pmm_temp: payload.ses_median_pmm_temp
  :field ses_median_pam_temp: payload.ses_median_pam_temp
  :field ses_median_pdm_temp: payload.ses_median_pdm_temp
  :field ses_voltage: payload.ses_voltage

seq:
  - id: header
    type: header
  - id: payload
    type: tmi0
    size: header.length - 14
    if: header.msg_type_id == 0

types:
  header:
    doc: |
      LoRa packet header (14 bytes). msg_type_id == 0 means TMI-0 telemetry frame.
    seq:
      - id: length
        type: u1
        doc: Total frame length in bytes
      - id: receiver_address
        type: u4
        doc: Receiver address (0xFFFFFFFF = broadcast)
      - id: transmitter_address
        type: u4
        doc: Transmitter address (satellite unique ID)
      - id: transaction_number
        type: u2
        doc: Transaction sequence number
      - id: reserved
        size: 2
      - id: msg_type_id
        type: s2be
        doc: Message type. 0 = TMI-0 telemetry frame

  tmi0:
    doc: |
      TMI-0 telemetry frame. Contains BRK (radio), MS (mission system),
      SOP (orientation/GNSS) and SES (power/energy) subsystem data.
    seq:
      - id: frame_start_mark
        contents: [0xf1, 0x0f]
        doc: Fixed sync marker 0xF10F
      - id: frame_definition
        type: u2
      - id: frame_number
        type: u2
        doc: Monotonically increasing frame counter
      - id: frame_generation_time
        type: u4
        doc: Satellite on-board time (seconds since boot)

      # BRK — radio/comms subsystem
      - id: brk_title
        type: str
        size: 24
        encoding: ASCII
        doc: Firmware version string (e.g. "BRK MW VER:02_12")
      - id: brk_number_active
        type: u1
        doc: Active radio module index
      - id: brk_restarts_count_active
        type: s4
        doc: Number of restarts of active radio module
      - id: brk_current_mode_id
        type: u1
        doc: Current operating mode ID
      - id: brk_transmitter_power_active
        type: s1
        doc: Transmitter output power (dBm)
      - id: brk_temp_active
        type: s1
        doc: Temperature of active radio module (°C)
      - id: brk_module_state_active
        size: 2
        doc: Bitmask of active module state flags
      - id: brk_voltage_offset_amplifier_active
        type: u2
        doc: PA voltage offset (raw ADC)
      - id: brk_last_received_packet_rssi_active
        type: s1
        doc: RSSI of last received packet (dBm)
      - id: brk_last_received_packet_snr_active
        type: s1
        doc: SNR of last received packet (dB, x4)
      - id: brk_archive_record_pointer
        type: u2
      - id: brk_last_received_packet_snr_inactive
        type: s1
        doc: SNR from inactive module

      # MS — mission/main system
      - id: ms_module_state
        size: 2
      - id: ms_payload_state
        size: 2
      - id: ms_temp
        type: s1
        doc: Mission system board temperature (°C)
      - id: ms_pn_supply_state
        type: u1

      # SOP — orientation and GNSS subsystem
      - id: sop_altitude_glonass
        type: s4
        doc: Altitude from GLONASS (meters)
      - id: sop_latitude_glonass
        type: s4
        doc: Latitude from GLONASS (degrees x 1e7)
      - id: sop_longitude_glonass
        type: s4
        doc: Longitude from GLONASS (degrees x 1e7)
      - id: sop_date_time_glonass
        type: u4
        doc: GLONASS timestamp
      - id: sop_magnetic_induction_module
        type: u2
        doc: Total magnetic field magnitude (nT)
      - id: sop_angular_velocity_vector
        size: 6
        doc: Angular velocity vector X,Y,Z (2 bytes each, raw)
      - id: sop_angle_priority1
        type: u2
      - id: sop_angle_priority2
        type: u2
      - id: sop_mk_temp_dsg1
        type: s1
        doc: Magnetometer/gyro board temp DSG1 (°C)
      - id: sop_mk_temp_dsg6
        type: s1
        doc: Magnetometer/gyro board temp DSG6 (°C)
      - id: sop_board_temp
        type: s1
        doc: Orientation board temperature (°C)
      - id: sop_state
        size: 2
      - id: sop_state_dsg
        size: 6
      - id: sop_orientation_number
        type: u1

      # SES — power/energy subsystem
      - id: ses_median_panel_x_temp_positive
        type: s1
        doc: Solar panel +X median temperature (°C)
      - id: ses_median_panel_x_temp_negative
        type: s1
        doc: Solar panel -X median temperature (°C)
      - id: ses_solar_panels_state
        size: 5
        doc: Solar panel state bitmask
      - id: ses_charge_level_m_ah
        type: u2
        doc: Battery charge level (mAh)
      - id: ses_battery_state
        size: 3
      - id: ses_charging_keys_state
        size: 2
      - id: ses_power_line_state
        type: u1
      - id: ses_total_charging_power
        type: s2
        doc: Total solar charging power (mW)
      - id: ses_total_generated_power
        type: u2
        doc: Total generated power (mW)
      - id: ses_total_power_load
        type: u2
        doc: Total power consumption (mW)
      - id: ses_median_pmm_temp
        type: s1
        doc: Power management module median temperature (°C)
      - id: ses_median_pam_temp
        type: s1
        doc: Power amplifier module median temperature (°C)
      - id: ses_median_pdm_temp
        type: s1
        doc: Power distribution module median temperature (°C)
      - id: ses_module_state
        size: 3
      - id: ses_voltage
        type: u2
        doc: System bus voltage (mV)
      - id: crc16
        type: u2
        doc: CRC-16 checksum
