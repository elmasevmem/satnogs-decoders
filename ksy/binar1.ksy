---
meta:
  id: binar1
  endian: be
doc: |
  :field v3v3: binar1_frame.v3v3
  :field vbat: binar1_frame.vbat
  :field solarpanelxx: binar1_frame.solarpanelxx
  :field solarpanelyy: binar1_frame.solarpanelyy
  :field c3v3: binar1_frame.c3v3
  :field batt: binar1_frame.batt
  :field soloutxx: binar1_frame.soloutxx
  :field solinxx: binar1_frame.solinxx
  :field soloutyy: binar1_frame.soloutyy
  :field solinyy: binar1_frame.solinyy
  :field magnetorquers0xx: binar1_frame.magnetorquers0xx
  :field magnetorquers0yy: binar1_frame.magnetorquers0yy
  :field magnetorquers0zz: binar1_frame.magnetorquers0zz
  :field magnetorquers1xx: binar1_frame.magnetorquers1xx
  :field magnetorquers1yy: binar1_frame.magnetorquers1yy
  :field solnegxx: binar1_frame.solnegxx
  :field solposxx: binar1_frame.solposxx
  :field solnegyy: binar1_frame.solnegyy
  :field solposyy: binar1_frame.solposyy
  :field bheat12: binar1_frame.bheat12
  :field bheat34: binar1_frame.bheat34
  :field lat: binar1_frame.lat
  :field lon: binar1_frame.lon
  :field message: binar1_frame.message

seq:
  - id: binar1_frame
    type: binar1_frame_t
types:
  binar1_frame_t:
    meta:
      encoding: ASCII
    doc: |
      Conversions:
        voltage=adcreading/2^16 * vref/vdiv_ratio
        vdiv_ratio = lowR/(highR+lowR)
        EngUnit = (voltage-offsetValue)/(ScalingRatio)
        EngUnit = (adcreading/2^16 * vref*(highR+lowR)/lowR)/(ScalingRatio)
    seq:
      - id: v3v3
        type: u2
        doc: |
          3V3 Voltage Line Measurement ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          10000	    10000	    0	          1
      - id: vbat
        type: u2
        doc: |
          Battery Voltage Measurement ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          24500	    10000	    0	          1
      - id: solarpanelxx
        type: u2
        doc: |
          SolarPanel XX Voltage ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          25000	    10000	    0	          1
      - id: solarpanelyy
        type: u2
        doc: |
          SolarPanel YY Voltage ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          25000	    10000	    0	          1
      - id: c3v3
        type: u2
        doc: |
          3V3 Current Draw ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,25	      0,8
      - id: batt
        type: u2
        doc: |
          Battery Current Draw ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,25	      0,8
      - id: soloutxx
        type: u2
        doc: |
          SolarPanelXX Output Current ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,25	      0,8
      - id: solinxx
        type: u2
        doc: |
          SolarPanelXX Input Current ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,25	      0,8
      - id: soloutyy
        type: u2
        doc: |
          SolarPanelYY Output Current ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,25	      0,8
      - id: solinyy
        type: u2
        doc: |
          SolarPanelYY Input Current ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,25	      0,8
      - id: magnetorquers0xx
        type: u2
        doc: |
          Magnetorquer0XX Current Draw ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0	          0,25
      - id: magnetorquers0yy
        type: u2
        doc: |
          Magnetorquer0YY Current Draw ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0	          0,25
      - id: magnetorquers0zz
        type: u2
        doc: |
          Magnetorquer0ZZ Current Draw ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0	          0,25
      - id: magnetorquers1xx
        type: u2
        doc: |
          Magnetorquer1XX Current Draw ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0	          0,25
      - id: magnetorquers1yy
        type: u2
        doc: |
          Magnetorquer1YY Current Draw ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0	          0,25
      - id: solnegxx
        type: u2
        doc: |
          SolarNegativeXX Temperature ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,42375	    0,00625
      - id: solposxx
        type: u2
        doc: |
          SolarPositiveXX Temperature ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,42375	    0,00625
      - id: solnegyy
        type: u2
        doc: |
          SolarNegativeYY Temperature ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,42375	    0,00625
      - id: solposyy
        type: u2
        doc: |
          SolarPositiveYY Temperature ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,42375	    0,00625
      - id: bheat12
        type: u2
        doc: |
          BatteryHeater12 Temperature ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,5	        0,01
      - id: bheat34
        type: u2
        doc: |
          BatteryHeater34 Temperature ADC Reading
          HighSideR	LowSideR	OffsetValue	ScalingRatio
          0	        10000	    0,5	        0,01
      - id: lat
        type: f4
        doc: 'Latitude '
      - id: lon
        type: f4
        doc: 'Longitude'
      - id: message
        type: str
        size: 36
        doc: 'Custom Message'
