meta:
  id: amusat
  endian: be
  title: AMUSAT
doc-ref: 'https://smallsatgasteam.github.io/GASPACS-Comms-Info/'
doc: |
  :field flag1: amusat.flag1
  :field ax25_header: amusat.ax25_header
  :field dest_address: amusat.ax25_header.dest_address
  :field dest_ssid: amusat.ax25_header.dest_ssid
  :field src_address: amusat.ax25_header.src_address
  :field src_ssid: amusat.ax25_header.src_ssid
  :field control_id: amusat.ax25_header.control_id
  :field pid: amusat.ax25_header.pid
  :field information_field: amusat.information_field
  :field packet_type: amusat.information_field.packet_type
  :field telemetry_data_1: amusat.information_field.telemetry_data_1
  :field sensor1: amusat.information_field.telemetry_data_1.sensor1
  :field sensor2: amusat.information_field.telemetry_data_1.sensor2
  :field sensor3: amusat.information_field.telemetry_data_1.sensor3
  :field sensor4: amusat.information_field.telemetry_data_1.sensor4
  :field battery_voltage: amusat.information_field.telemetry_data_1.battery_voltage
  :field battery_temperature: amusat.information_field.telemetry_data_1.battery_temperature
  :field battery_soc: amusat.information_field.telemetry_data_1.battery_soc
  :field battery_current: amusat.information_field.telemetry_data_1.battery_current
  :field temp_in: amusat.information_field.telemetry_data_1.temp_in
  :field temp_out: amusat.information_field.telemetry_data_1.temp_out
  :field temp_3: amusat.information_field.telemetry_data_1.temp_3
  :field pl_temp: amusat.information_field.telemetry_data_1.pl_temp
  :field rtc: amusat.information_field.telemetry_data_1.rtc
  :field temp_out_l: amusat.information_field.telemetry_data_1.temp_out_l
  :field temp_out_h: amusat.information_field.telemetry_data_1.temp_out_h
  :field acceleration_x: amusat.information_field.telemetry_data_1.acceleration_x
  :field acceleration_y: amusat.information_field.telemetry_data_1.acceleration_y
  :field acceleration_z: amusat.information_field.telemetry_data_1.acceleration_z
  :field magnetic_field_x: amusat.information_field.telemetry_data_1.magnetic_field_x
  :field magnetic_field_y: amusat.information_field.telemetry_data_1.magnetic_field_y
  :field magnetic_field_z: amusat.information_field.telemetry_data_1.magnetic_field_z
  :field angular_rate_x: amusat.information_field.telemetry_data_1.angular_rate_x
  :field angular_rate_y: amusat.information_field.telemetry_data_1.angular_rate_y
  :field angular_rate_z: amusat.information_field.telemetry_data_1.angular_rate_z
  :field velocity: amusat.information_field.telemetry_data_1.velocity
  :field latitude: amusat.information_field.telemetry_data_1.latitude
  :field longitude: amusat.information_field.telemetry_data_1.longitude
  :field gps_time: amusat.information_field.telemetry_data_1.gps_time
  :field solar_deployment_status: amusat.information_field.telemetry_data_1.solar_deployment_status
  :field eps_health_status: amusat.information_field.telemetry_data_1.eps_health_status
  :field adcs_health_status: amusat.information_field.telemetry_data_1.adcs_health_status
  :field payload_health_status: amusat.information_field.telemetry_data_1.payload_health_status
  :field com_health_status: amusat.information_field.telemetry_data_1.com_health_status
  :field battery1_health_status: amusat.information_field.telemetry_data_1.battery1_health_status
  :field battery2_health_status: amusat.information_field.telemetry_data_1.battery2_health_status
  :field image_data_0: amusat.information_field.image_data_0
  :field image_number: amusat.information_field.image_data_0.image_number
  :field total_image_packets: amusat.information_field.image_data_0.total_image_packets
  :field image_packet_number: amusat.information_field.image_data_0.image_packet_number
  :field payload_array_size: amusat.information_field.image_data_0.payload_array_size
  :field payload_data: amusat.information_field.image_data_0.payload_data
  :field fcs: amusat.fcs
  :field flag2: amusat.flag2

seq:
  - id: flag1
    type: u1
    doc: "AX.25 Flag 1 (1 byte)"

  - id: ax25_header
    type: ax25_header_struct
    doc: "AX.25 Header"

  - id: information_field
    type: information_field_struct
    doc: "Information Field"

  - id: fcs
    type: u2
    doc: "Frame Check Sequence (FCS) (2 bytes)"

  - id: flag2
    type: u1
    doc: "AX.25 Flag 2 (1 byte)"

types:
  ax25_header_struct:
    seq:
      - id: dest_address
        type: str
        size: 7
        encoding: "ASCII"
        doc: "Destination address (7 bytes)"

      - id: dest_ssid
        type: u1
        doc: "Destination SSID (1 byte)"

      - id: src_address
        type: str
        size: 7
        encoding: "ASCII"
        doc: "Source address (7 bytes)"

      - id: src_ssid
        type: u1
        doc: "Source SSID (1 byte)"

      - id: control_id
        type: u1
        doc: "Control ID (1 byte)"

      - id: pid
        type: u1
        doc: "Packet ID (1 byte)"

  information_field_struct:
    seq:
      - id: packet_type
        type: u1
        doc: "Packet Type (1 byte)"

      - id: telemetry_data_1
        type: telemetry_data_struct_1
        doc: "Telemetry Data (Type 1)"
        if: packet_type == 1

      - id: image_data_0
        type: image_data_struct_0
        doc: "Image Data (Type 0)"
        if: packet_type == 0

  telemetry_data_struct_1:
    seq:
      - id: sensor1
        type: f4
        doc: "CURRENT SENSOR_1 - Measures current (CURRENT)"

      - id: sensor2
        type: f4
        doc: "CURRENT SENSOR_2 - Measures current (CURRENT)"

      - id: sensor3
        type: f4
        doc: "CURRENT SENSOR_3 - Measures current (CURRENT)"

      - id: sensor4
        type: f4
        doc: "CURRENT SENSOR_4 - Measures current (CURRENT)"

      - id: battery_voltage
        type: f4
        doc: "BATTERY VOLT. FUEL GUAGE 1 - Battery voltage (CURRENT)"

      - id: battery_temperature
        type: f4
        doc: "BATTERY TEMP. FUEL GUAGE 1 - Temperature (CELSIUS)"

      - id: battery_soc
        type: f4
        doc: "BATTERY STATE OF CHARGE - SOC alarm level (percentage)"

      - id: battery_current
        type: f4
        doc: "BAT. CURRENT FUEL GUAGE 1 - Battery current (CURRENT)"

      - id: temp_in
        type: u1
        doc: "TEMP_IN - Temperature inside"

      - id: temp_out
        type: u1
        doc: "TEMP_OUT - Temperature outside"

      - id: temp_3
        type: u1
        doc: "TEMP_3 - Temperature data 2 LSB"

      - id: pl_temp
        type: u1
        doc: "PL_TEMP - Temperature payload"

      - id: rtc
        type: u8
        doc: "RTC - Seconds since Epoch time"

      - id: temp_out_l
        type: u1
        doc: "TEMP_OUT_L - Temperature data LSB"

      - id: temp_out_h
        type: u1
        doc: "TEMP_OUT_H - Temperature data MSB"

      - id: acceleration_x
        type: f4
        doc: "A_X - acceleration along X axis (m/s^2)"

      - id: acceleration_y
        type: f4
        doc: "A_Y - acceleration along Y axis (m/s^2)"

      - id: acceleration_z
        type: f4
        doc: "A_Z - acceleration along Z axis (m/s^2)"

      - id: magnetic_field_x
        type: f4
        doc: "MF_X - Magnetic field strength - X axis (uT)"

      - id: magnetic_field_y
        type: f4
        doc: "MF_Y - Magnetic field strength - Y axis (uT)"

      - id: magnetic_field_z
        type: f4
        doc: "MF_Z - Magnetic field strength - Z axis (uT)"

      - id: angular_rate_x
        type: f4
        doc: "AR_X - Angular rate along X-axis (dps)"

      - id: angular_rate_y
        type: f4
        doc: "AR_Y - Angular rate along Y-axis (dps)"

      - id: angular_rate_z
        type: f4
        doc: "AR_Z - Angular rate along Z-axis (dps)"

      - id: velocity
        type: f4
        doc: "VELOCITY - Velocity"

      - id: latitude
        type: f4
        doc: "LATITUDE - Latitude"

      - id: longitude
        type: f4
        doc: "LONGITUDE - Longitude"

      - id: gps_time
        type: u8
        doc: "TIME - GPS Time"

      - id: solar_deployment_status
        type: b1
        doc: "SOLAR DEPLOYMENT STATUS - Binary"

      - id: eps_health_status
        type: b1
        doc: "EPS HEALTH STATUS - Binary"

      - id: adcs_health_status
        type: b1
        doc: "ADCS HEALTH STATUS - Binary"

      - id: payload_health_status
        type: b1
        doc: "PAYLOAD HEALTH STATUS - Binary"

      - id: com_health_status
        type: b1
        doc: "COM HEALTH STATUS - Binary"

      - id: battery1_health_status
        type: b1
        doc: "BATTERY 1 HEALTH STATUS - Binary"

      - id: battery2_health_status
        type: b1
        doc: "BATTERY 2 HEALTH STATUS - Binary"
          
  image_data_struct_0:
    seq:
      - id: image_number
        type: u1
        doc: "Image Number (1 byte)"

      - id: total_image_packets
        type: u1
        doc: "Toal Image Packets (1 byte)"

      - id: image_packet_number
        type: u1
        doc: "Image Packet Number (1 byte)"

      - id: payload_array_size
        type: u1
        doc: "Payload Array Size (1 byte)"    

      - id: payload_data
        type: b251
        doc: "Image Payload Data (251 bytes)"
