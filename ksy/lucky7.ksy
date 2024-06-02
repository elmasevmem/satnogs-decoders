---
meta:
  id: lucky7
  endian: be
# 2024-05-30, DL7NDR
# doc-ref: https://www.lucky7satellite.org/download/Lucky-7_-_Amateur_Radio_Information.pdf
doc: |
  :field obc_id: obc_id
  :field mission_counter: mission_counter
  :field total_reset_counter: total_reset_counter
  :field swap_reset_counter: swap_reset_counter
  :field battery_voltage: battery_voltage
  :field mcu_temperature: mcu_temperature
  :field pa_temperature: pa_temperature
  :field processor_current: processor_current
  :field mcu_voltage_3v3: mcu_voltage_3v3
  :field mcu_voltage_1v2: mcu_voltage_1v2
  :field angular_rate_x_axis: angular_rate_x_axis
  :field angular_rate_y_axis: angular_rate_y_axis
  :field angular_rate_z_axis: angular_rate_z_axis
  :field antenna_burnwire: antenna_burnwire

seq:
  - id: obc_id
    type: s2le
    doc: '00000 = Nominal, 0080 = Redundant'
    enum: obc_id
  - id: mission_counter
    type: s4
    doc: 'last byte (unused) borrowed from obc_id to be able to use type s4; Counter since OBC Reset or OBC Swap in [s]'
  - id: callsign_and_satellite_name
    type: str
    size: 12
    encoding: ASCII
    valid: "'OK0SATLUCKY7'"
  - id: total_reset_counter
    type: s2
    doc: 'Total no. of resets'
  - id: swap_reset_counter
    type: s2
    doc: 'No. of resets since OBC Swap'
  - id: battery_voltage
    type: s1
    doc: '* 50 mV; according to documentation it should be unsigned (u1) instead of signed (s1), but then it would be 9.x Volts'
  - id: mcu_temperature
    type: s1
    doc: '[°C]'
  - id: pa_temperature
    type: s1
    doc: '[°C]'
  - id: processor_current
    type: u1
    doc: '[mA]'
  - id: mcu_voltage_3v3
    type: u1
    doc: '* 50 mV'
  - id: mcu_voltage_1v2
    type: u1
    doc: '* 50 mV'
  - id: angular_rate_x_axis
    type: s2
    doc: 'X [°/s], range +/- 2000 °/s; 0x07d1 = 2001 = Gyro off'
    enum: gyro_off
  - id: angular_rate_y_axis
    type: s2
    doc: 'Y [°/s], range +/- 2000 °/s; 0x07d1 = 2001 = Gyro off'
    enum: gyro_off
  - id: angular_rate_z_axis
    type: s2
    doc: 'Z [°/s], range +/- 2000 °/s; 0x07d1 = 2001 = Gyro off'
    enum: gyro_off
  - id: antenna_burnwire
    type: u1
    enum: burnwire
    doc: '0x01 = enabled, normally 0x00 = disabled'
enums:
  gyro_off:
     2001: 'gyro_off'
  burnwire:
     0x01: 'enabled'
     0x00: 'disabled'
  obc_id:
     0x0000: 'nominal'
     0x0080: 'redundant'
