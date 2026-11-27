---
meta:
  id: sakhacubecholbon
  title: SAKHACUBE-CHOLBON decoder (Sputnix USP with EDU16 payload messages)
  endian: le

doc: |
  :field callsign: ax25_frame.ax25_header.dest_callsign_raw.callsign_ror.callsign
  :field ssid_mask: ax25_frame.ax25_header.dest_ssid_raw.ssid_mask
  :field ssid: ax25_frame.ax25_header.dest_ssid_raw.ssid
  :field src_callsign_raw_callsign: ax25_frame.ax25_header.src_callsign_raw.callsign_ror.callsign
  :field src_ssid_raw_ssid_mask: ax25_frame.ax25_header.src_ssid_raw.ssid_mask
  :field src_ssid_raw_ssid: ax25_frame.ax25_header.src_ssid_raw.ssid
  :field ctl: ax25_frame.ax25_header.ctl
  :field pid: ax25_frame.ax25_header.pid
  :field payload___packet_type: ax25_frame.payload.___.packet_type
  :field t_amp: ax25_frame.payload.0.tlm.t_amp
  :field t_uhf: ax25_frame.payload.0.tlm.t_uhf
  :field rssi_rx: ax25_frame.payload.0.tlm.rssi_rx
  :field pf: ax25_frame.payload.0.tlm.pf
  :field pb: ax25_frame.payload.0.tlm.pb
  :field nres_uhf: ax25_frame.payload.0.tlm.nres_uhf
  :field fl_uhf: ax25_frame.payload.0.tlm.fl_uhf
  :field time_uhf: ax25_frame.payload.0.tlm.time_uhf
  :field uptime_uhf: ax25_frame.payload.0.tlm.uptime_uhf
  :field current_uhf: ax25_frame.payload.0.tlm.current_uhf
  :field uuhf: ax25_frame.payload.0.tlm.uuhf
  :field rssi_idle: ax25_frame.payload.0.tlm.rssi_idle
  :field rxbitrate: ax25_frame.payload.0.tlm.rxbitrate
  :field num_active_schedules: ax25_frame.payload.0.tlm.num_active_schedules
  :field reset_during_sch: ax25_frame.payload.0.tlm.reset_during_sch
  :field backup_sch_active: ax25_frame.payload.0.tlm.backup_sch_active
  :field usb1: ax25_frame.payload.1.tlm.usb1
  :field usb2: ax25_frame.payload.1.tlm.usb2
  :field usb3: ax25_frame.payload.1.tlm.usb3
  :field isb1: ax25_frame.payload.1.tlm.isb1
  :field isb2: ax25_frame.payload.1.tlm.isb2
  :field isb3: ax25_frame.payload.1.tlm.isb3
  :field iab: ax25_frame.payload.1.tlm.iab
  :field ich1: ax25_frame.payload.1.tlm.ich1
  :field ich2: ax25_frame.payload.1.tlm.ich2
  :field ich3: ax25_frame.payload.1.tlm.ich3
  :field ich4: ax25_frame.payload.1.tlm.ich4
  :field ich5: ax25_frame.payload.1.tlm.ich5
  :field t1_pw: ax25_frame.payload.1.tlm.t1_pw
  :field t2_pw: ax25_frame.payload.1.tlm.t2_pw
  :field t3_pw: ax25_frame.payload.1.tlm.t3_pw
  :field t4_pw: ax25_frame.payload.1.tlm.t4_pw
  :field flags1: ax25_frame.payload.1.tlm.flags1
  :field flags2: ax25_frame.payload.1.tlm.flags2
  :field flags3: ax25_frame.payload.1.tlm.flags3
  :field reserved1: ax25_frame.payload.1.tlm.reserved1
  :field uab: ax25_frame.payload.1.tlm.uab
  :field reg_tel_id: ax25_frame.payload.1.tlm.reg_tel_id
  :field time: ax25_frame.payload.1.tlm.time
  :field nres_ps: ax25_frame.payload.1.tlm.nres_ps
  :field fl_ps: ax25_frame.payload.1.tlm.fl_ps
  :field uab1: ax25_frame.payload.1.tlm.uab1
  :field uab2: ax25_frame.payload.1.tlm.uab2
  :field capacity: ax25_frame.payload.1.tlm.capacity
  :field pl_main_timestamp: ax25_frame.pl_main.tlm.head.timestamp
  :field pl_main_last_gs_contact: ax25_frame.pl_main.tlm.head.last_gs_contact
  :field pl_main_status_flags: ax25_frame.pl_main.tlm.head.status_flags
  :field pl_main_safe_mode: ax25_frame.pl_main.tlm.head.safe_mode
  :field pl_main_low_power: ax25_frame.pl_main.tlm.head.low_power
  :field pl_main_time_lock: ax25_frame.pl_main.tlm.head.time_lock
  :field pl_main_overcurrent: ax25_frame.pl_main.tlm.head.overcurrent
  :field pl_main_orbit_valid: ax25_frame.pl_main.tlm.head.orbit_valid
  :field pl_main_sstv_event: ax25_frame.pl_main.tlm.head.sstv_event
  :field pl_main_sstv_held: ax25_frame.pl_main.tlm.head.sstv_held
  :field pl_main_speed_step: ax25_frame.pl_main.tlm.head.speed_step
  :field pl_main_nodes_present: ax25_frame.pl_main.tlm.head.nodes_present
  :field pl_main_muxpos: ax25_frame.pl_main.tlm.head.muxpos
  :field pl_main_node_pwr_status: ax25_frame.pl_main.tlm.head.node_pwr_status
  :field pl_main_node_rst_status: ax25_frame.pl_main.tlm.head.node_rst_status
  :field pl_main_cluster_tx_bytes: ax25_frame.pl_main.tlm.head.cluster_tx_bytes
  :field pl_main_cluster_rx_bytes: ax25_frame.pl_main.tlm.head.cluster_rx_bytes
  :field pl_main_sbc_last_reply: ax25_frame.pl_main.tlm.head.sbc_last_reply
  :field pl_main_log_sequence: ax25_frame.pl_main.tlm.head.log_sequence
  :field pl_main_active_schedules: ax25_frame.pl_main.tlm.head.active_schedules
  :field pl_main_scheduler_queue_len: ax25_frame.pl_main.tlm.head.scheduler_queue_len
  :field pl_main_bus_current: ax25_frame.pl_main.tlm.head.bus_current
  :field pl_main_bus_current_max: ax25_frame.pl_main.tlm.head.bus_current_max
  :field pl_main_adcs_rate_x: ax25_frame.pl_main.tlm.adcs_rate_x
  :field pl_main_adcs_rate_y: ax25_frame.pl_main.tlm.adcs_rate_y
  :field pl_main_adcs_rate_z: ax25_frame.pl_main.tlm.adcs_rate_z
  :field pl_main_adcs_mag_x: ax25_frame.pl_main.tlm.adcs_mag_x
  :field pl_main_adcs_mag_y: ax25_frame.pl_main.tlm.adcs_mag_y
  :field pl_main_adcs_mag_z: ax25_frame.pl_main.tlm.adcs_mag_z
  :field pl_main_adcs_flags: ax25_frame.pl_main.tlm.adcs_flags
  :field pl_main_adcs_on: ax25_frame.pl_main.tlm.adcs_on
  :field pl_main_adcs_valid: ax25_frame.pl_main.tlm.adcs_valid
  :field pl_main_adcs_bdot: ax25_frame.pl_main.tlm.adcs_bdot
  :field pl_main_adcs_last_bdot: ax25_frame.pl_main.tlm.adcs_last_bdot
  :field pl_alt_timestamp: ax25_frame.pl_alt.tlm.head.timestamp
  :field pl_alt_last_gs_contact: ax25_frame.pl_alt.tlm.head.last_gs_contact
  :field pl_alt_status_flags: ax25_frame.pl_alt.tlm.head.status_flags
  :field pl_alt_safe_mode: ax25_frame.pl_alt.tlm.head.safe_mode
  :field pl_alt_low_power: ax25_frame.pl_alt.tlm.head.low_power
  :field pl_alt_time_lock: ax25_frame.pl_alt.tlm.head.time_lock
  :field pl_alt_overcurrent: ax25_frame.pl_alt.tlm.head.overcurrent
  :field pl_alt_orbit_valid: ax25_frame.pl_alt.tlm.head.orbit_valid
  :field pl_alt_sstv_event: ax25_frame.pl_alt.tlm.head.sstv_event
  :field pl_alt_sstv_held: ax25_frame.pl_alt.tlm.head.sstv_held
  :field pl_alt_speed_step: ax25_frame.pl_alt.tlm.head.speed_step
  :field pl_alt_nodes_present: ax25_frame.pl_alt.tlm.head.nodes_present
  :field pl_alt_muxpos: ax25_frame.pl_alt.tlm.head.muxpos
  :field pl_alt_node_pwr_status: ax25_frame.pl_alt.tlm.head.node_pwr_status
  :field pl_alt_node_rst_status: ax25_frame.pl_alt.tlm.head.node_rst_status
  :field pl_alt_cluster_tx_bytes: ax25_frame.pl_alt.tlm.head.cluster_tx_bytes
  :field pl_alt_cluster_rx_bytes: ax25_frame.pl_alt.tlm.head.cluster_rx_bytes
  :field pl_alt_sbc_last_reply: ax25_frame.pl_alt.tlm.head.sbc_last_reply
  :field pl_alt_log_sequence: ax25_frame.pl_alt.tlm.head.log_sequence
  :field pl_alt_active_schedules: ax25_frame.pl_alt.tlm.head.active_schedules
  :field pl_alt_scheduler_queue_len: ax25_frame.pl_alt.tlm.head.scheduler_queue_len
  :field pl_alt_bus_current: ax25_frame.pl_alt.tlm.head.bus_current
  :field pl_alt_bus_current_max: ax25_frame.pl_alt.tlm.head.bus_current_max
  :field pl_alt_mfs_flags: ax25_frame.pl_alt.tlm.mfs_flags
  :field pl_alt_mfs_enabled: ax25_frame.pl_alt.tlm.mfs_enabled
  :field pl_alt_mfs_ready: ax25_frame.pl_alt.tlm.mfs_ready
  :field pl_alt_mfs_scanning: ax25_frame.pl_alt.tlm.mfs_scanning
  :field pl_alt_mfs_locked: ax25_frame.pl_alt.tlm.mfs_locked
  :field pl_alt_mfs_ax25: ax25_frame.pl_alt.tlm.mfs_ax25
  :field pl_alt_mfs_more: ax25_frame.pl_alt.tlm.mfs_more
  :field pl_alt_mfs_on_air: ax25_frame.pl_alt.tlm.mfs_on_air
  :field pl_alt_mfs_replay: ax25_frame.pl_alt.tlm.mfs_replay
  :field pl_alt_mfs_cached: ax25_frame.pl_alt.tlm.mfs_cached
  :field pl_alt_mfs_sent: ax25_frame.pl_alt.tlm.mfs_sent
  :field pl_alt_mfs_failed: ax25_frame.pl_alt.tlm.mfs_failed
  :field pl_alt_mfs_next_id: ax25_frame.pl_alt.tlm.mfs_next_id
  :field pl_alt_mfs_next_slot: ax25_frame.pl_alt.tlm.mfs_next_slot
  :field pl_alt_sstv_state: ax25_frame.pl_alt.tlm.sstv_state
  :field pl_alt_sstv_flags: ax25_frame.pl_alt.tlm.sstv_flags
  :field pl_alt_sstv_set: ax25_frame.pl_alt.tlm.sstv_set
  :field pl_alt_sstv_area: ax25_frame.pl_alt.tlm.sstv_area
  :field pl_alt_sstv_grid: ax25_frame.pl_alt.tlm.sstv_grid
  :field pl_alt_sstv_fix: ax25_frame.pl_alt.tlm.sstv_fix
  :field pl_alt_sstv_on_air: ax25_frame.pl_alt.tlm.sstv_on_air
  :field pl_alt_sstv_next_file: ax25_frame.pl_alt.tlm.sstv_next_file
  :field pl_alt_sstv_sent: ax25_frame.pl_alt.tlm.sstv_sent
  :field pl_alt_sstv_refused: ax25_frame.pl_alt.tlm.sstv_refused
  :field pl_alt_sstv_out_of_area: ax25_frame.pl_alt.tlm.sstv_out_of_area
  :field pl_alt_sstv_last_tx: ax25_frame.pl_alt.tlm.sstv_last_tx
  :field rs_flags: ax25_frame.pl_rs.tlm.flags
  :field rs_sensing: ax25_frame.pl_rs.tlm.sensing
  :field rs_event: ax25_frame.pl_rs.tlm.event
  :field rs_product_ready: ax25_frame.pl_rs.tlm.product_ready
  :field rs_saturated: ax25_frame.pl_rs.tlm.saturated
  :field rs_drift_step: ax25_frame.pl_rs.tlm.drift_step
  :field rs_diag_mode: ax25_frame.pl_rs.tlm.diag_mode
  :field rs_frozen: ax25_frame.pl_rs.tlm.frozen
  :field rs_hv_trip: ax25_frame.pl_rs.tlm.hv_trip
  :field rs_interval_ms: ax25_frame.pl_rs.tlm.interval_ms
  :field rs_counts: ax25_frame.pl_rs.tlm.counts
  :field rs_triggers: ax25_frame.pl_rs.tlm.triggers
  :field rs_n_bands: ax25_frame.pl_rs.tlm.n_bands
  :field rs_band0: ax25_frame.pl_rs.tlm.band0
  :field rs_band1: ax25_frame.pl_rs.tlm.band1
  :field rs_band2: ax25_frame.pl_rs.tlm.band2
  :field rs_band3: ax25_frame.pl_rs.tlm.band3
  :field rs_band4: ax25_frame.pl_rs.tlm.band4
  :field rs_band5: ax25_frame.pl_rs.tlm.band5
  :field rs_band6: ax25_frame.pl_rs.tlm.band6
  :field rs_band7: ax25_frame.pl_rs.tlm.band7
  :field rs_hv_temp: ax25_frame.pl_rs.tlm.hv_temp
  :field rs_amp_temp: ax25_frame.pl_rs.tlm.amp_temp
  :field rs_sipm_temp: ax25_frame.pl_rs.tlm.sipm_temp
  :field rs_mcu_temp: ax25_frame.pl_rs.tlm.mcu_temp
  :field rs_vbias: ax25_frame.pl_rs.tlm.vbias
  :field rs_pot_hv: ax25_frame.pl_rs.tlm.pot_hv
  :field rs_pot_amp: ax25_frame.pl_rs.tlm.pot_amp
  :field rs_pot_det: ax25_frame.pl_rs.tlm.pot_det
  :field rs_rest_mv: ax25_frame.pl_rs.tlm.rest_mv
  :field rs_rest_noise_mv: ax25_frame.pl_rs.tlm.rest_noise_mv
  :field rs_baseline_cps: ax25_frame.pl_rs.tlm.baseline_cps
  :field rs_product_id: ax25_frame.pl_rs.tlm.product_id
  :field rs_product_len: ax25_frame.pl_rs.tlm.product_len
  :field rs_product_age_ms: ax25_frame.pl_rs.tlm.product_age_ms
  :field rs_light_xn: ax25_frame.pl_rs.tlm.light_xn
  :field rs_light_xp: ax25_frame.pl_rs.tlm.light_xp
  :field rs_light_yn: ax25_frame.pl_rs.tlm.light_yn
  :field rs_light_yp: ax25_frame.pl_rs.tlm.light_yp
  :field rs_light_zn: ax25_frame.pl_rs.tlm.light_zn
  :field rs_light_zp: ax25_frame.pl_rs.tlm.light_zp
  :field rs_below_threshold: ax25_frame.pl_rs.tlm.below_threshold
  :field rs_pileup: ax25_frame.pl_rs.tlm.pileup
  :field rs_live_ms: ax25_frame.pl_rs.tlm.live_ms
  :field rs_stat_triggers: ax25_frame.pl_rs.tlm.stat_triggers
  :field rs_stat_accepted: ax25_frame.pl_rs.tlm.stat_accepted
  :field rs_stat_below_threshold: ax25_frame.pl_rs.tlm.stat_below_threshold
  :field rs_stat_pileup: ax25_frame.pl_rs.tlm.stat_pileup
  :field rs_stat_busy: ax25_frame.pl_rs.tlm.stat_busy
  :field rs_stat_live_ms: ax25_frame.pl_rs.tlm.stat_live_ms
  :field rs_stat_edge_delay0: ax25_frame.pl_rs.tlm.stat_edge_delay0
  :field rs_stat_edge_delay1: ax25_frame.pl_rs.tlm.stat_edge_delay1
  :field rs_stat_edge_delay2: ax25_frame.pl_rs.tlm.stat_edge_delay2
  :field rs_stat_edge_delay3: ax25_frame.pl_rs.tlm.stat_edge_delay3
  :field rs_stat_edge_delay4: ax25_frame.pl_rs.tlm.stat_edge_delay4
  :field rs_stat_edge_delay5: ax25_frame.pl_rs.tlm.stat_edge_delay5
  :field rs_stat_edge_delay6: ax25_frame.pl_rs.tlm.stat_edge_delay6
  :field rs_stat_edge_delay7: ax25_frame.pl_rs.tlm.stat_edge_delay7
  :field rs_tlm_uptime: ax25_frame.pl_rs.tlm.tlm_uptime
  :field rs_tlm_flags: ax25_frame.pl_rs.tlm.tlm_flags
  :field rs_tlm_sensing: ax25_frame.pl_rs.tlm.tlm_sensing
  :field rs_tlm_event: ax25_frame.pl_rs.tlm.tlm_event
  :field rs_tlm_product_ready: ax25_frame.pl_rs.tlm.tlm_product_ready
  :field rs_tlm_drift_compensation: ax25_frame.pl_rs.tlm.tlm_drift_compensation
  :field rs_tlm_diag_mode: ax25_frame.pl_rs.tlm.tlm_diag_mode
  :field rs_tlm_frozen: ax25_frame.pl_rs.tlm.tlm_frozen
  :field rs_tlm_hv_trip: ax25_frame.pl_rs.tlm.tlm_hv_trip
  :field rs_tlm_total_counts: ax25_frame.pl_rs.tlm.tlm_total_counts
  :field att_time: ax25_frame.pl_att.tlm.time
  :field att_flags: ax25_frame.pl_att.tlm.flags
  :field att_orbit: ax25_frame.pl_att.tlm.orbit
  :field att_mag: ax25_frame.pl_att.tlm.mag
  :field att_light: ax25_frame.pl_att.tlm.light
  :field att_sun_valid: ax25_frame.pl_att.tlm.sun_valid
  :field att_triad: ax25_frame.pl_att.tlm.triad
  :field att_eclipse: ax25_frame.pl_att.tlm.eclipse
  :field att_angle: ax25_frame.pl_att.tlm.angle
  :field att_rate_high: ax25_frame.pl_att.tlm.rate_high
  :field att_bdot: ax25_frame.pl_att.tlm.bdot
  :field att_point_sample: ax25_frame.pl_att.tlm.point_sample
  :field att_eop: ax25_frame.pl_att.tlm.eop
  :field att_run: ax25_frame.pl_att.tlm.run
  :field att_now: ax25_frame.pl_att.tlm.now
  :field att_albedo: ax25_frame.pl_att.tlm.albedo
  :field att_frame: ax25_frame.pl_att.tlm.frame
  :field att_point_status: ax25_frame.pl_att.tlm.point_status
  :field att_set_id: ax25_frame.pl_att.tlm.set_id
  :field att_r_x: ax25_frame.pl_att.tlm.r_x
  :field att_r_y: ax25_frame.pl_att.tlm.r_y
  :field att_r_z: ax25_frame.pl_att.tlm.r_z
  :field att_v_x: ax25_frame.pl_att.tlm.v_x
  :field att_v_y: ax25_frame.pl_att.tlm.v_y
  :field att_v_z: ax25_frame.pl_att.tlm.v_z
  :field att_q_w: ax25_frame.pl_att.tlm.q_w
  :field att_q_x: ax25_frame.pl_att.tlm.q_x
  :field att_q_y: ax25_frame.pl_att.tlm.q_y
  :field att_q_z: ax25_frame.pl_att.tlm.q_z
  :field att_sun_x: ax25_frame.pl_att.tlm.sun_x
  :field att_sun_y: ax25_frame.pl_att.tlm.sun_y
  :field att_sun_z: ax25_frame.pl_att.tlm.sun_z
  :field att_mag_x: ax25_frame.pl_att.tlm.mag_x
  :field att_mag_y: ax25_frame.pl_att.tlm.mag_y
  :field att_mag_z: ax25_frame.pl_att.tlm.mag_z
  :field att_rate_x: ax25_frame.pl_att.tlm.rate_x
  :field att_rate_y: ax25_frame.pl_att.tlm.rate_y
  :field att_rate_z: ax25_frame.pl_att.tlm.rate_z
  :field att_field_ref: ax25_frame.pl_att.tlm.field_ref
  :field att_field_check: ax25_frame.pl_att.tlm.field_check
  :field att_field_sun_angle: ax25_frame.pl_att.tlm.field_sun_angle
  :field att_nadir_angle: ax25_frame.pl_att.tlm.nadir_angle
  :field mfs_digital_id: ax25_frame.pl_digital.tlm.id
  :field mfs_digital_text: ax25_frame.pl_digital.tlm.text
  :field echo_magic: ax25_frame.pl_echo.tlm.magic
  :field echo_chat_seq: ax25_frame.pl_echo.tlm.chat.seq
  :field echo_chat_from: ax25_frame.pl_echo.tlm.chat.from_call
  :field echo_chat_to: ax25_frame.pl_echo.tlm.chat.to_call
  :field echo_chat_text: ax25_frame.pl_echo.tlm.chat.text
  :field chat_stored_sequence: ax25_frame.pl_chat.tlm.key.sequence
  :field chat_stored_page: ax25_frame.pl_chat.tlm.key.page
  :field chat_stored_offset: ax25_frame.pl_chat.tlm.key.offset
  :field chat_stored_time: ax25_frame.pl_chat.tlm.stored_time
  :field chat_stored_seq: ax25_frame.pl_chat.tlm.chat.seq
  :field chat_stored_from: ax25_frame.pl_chat.tlm.chat.from_call
  :field chat_stored_to: ax25_frame.pl_chat.tlm.chat.to_call
  :field chat_stored_text: ax25_frame.pl_chat.tlm.chat.text
  :field chat_replay_count: ax25_frame.pl_replay_end.tlm.count
  :field chat_replay_more: ax25_frame.pl_replay_end.tlm.more
  :field chat_replay_last_sequence: ax25_frame.pl_replay_end.tlm.last.sequence
  :field chat_replay_last_page: ax25_frame.pl_replay_end.tlm.last.page
  :field chat_replay_last_offset: ax25_frame.pl_replay_end.tlm.last.offset

seq:
  - id: ax25_frame
    type: ax25_frame
    doc-ref: 'https://www.tapr.org/pdf/AX25.2.2.pdf'
types:
  ax25_frame:
    seq:
      - id: ax25_header
        type: ax25_header
      - id: payload
        type: beacon_tlm
        repeat: eos
    instances:
      pl_main:
        pos: 0
        size: 0
        type: usp_find(0x1c1c)
      pl_alt:
        pos: 0
        size: 0
        type: usp_find(0x1c1d)
      pl_rs:
        pos: 0
        size: 0
        type: usp_find(0x1033)
      pl_att:
        pos: 0
        size: 0
        type: usp_find(0x0876)
      pl_digital:
        pos: 0
        size: 0
        type: usp_find(0x0847)
      pl_echo:
        pos: 0
        size: 0
        type: usp_find(0x0881)
      pl_chat:
        pos: 0
        size: 0
        type: usp_find(0x0849)
      pl_replay_end:
        pos: 0
        size: 0
        type: usp_find(0x084a)

  usp_find:
    doc: |
      Finds a USP packet with the given msgid in the payload of the parent ax25_frame.
      Returns a beacon_tlm instance with the found packet, or an empty instance if not found.
    params:
      - id: msgid
        type: u2
    instances:
      idx:
        value: >-
          (_parent.payload.size > 0 and _parent.payload[0].pl_msgid == msgid) ? 0 :
          (_parent.payload.size > 1 and _parent.payload[1].pl_msgid == msgid) ? 1 :
          (_parent.payload.size > 2 and _parent.payload[2].pl_msgid == msgid) ? 2 :
          (_parent.payload.size > 3 and _parent.payload[3].pl_msgid == msgid) ? 3 :
          (_parent.payload.size > 4 and _parent.payload[4].pl_msgid == msgid) ? 4 :
          (_parent.payload.size > 5 and _parent.payload[5].pl_msgid == msgid) ? 5 :
          (_parent.payload.size > 6 and _parent.payload[6].pl_msgid == msgid) ? 6 :
          (_parent.payload.size > 7 and _parent.payload[7].pl_msgid == msgid) ? 7 :
          -1
      tlm:
        value: _parent.payload[idx].tlm
        if: idx >= 0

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
          any-of: ['"RS18S"', '"RS18S "', '"RS18S\0"', '"R0QBG"', '"R0QBG "', '"R0QBG\0"']

  ssid_mask:
    seq:
      - id: ssid_mask
        type: u1
    instances:
      ssid:
        value: (ssid_mask & 0x0f) >> 1

  beacon_tlm:
    seq:
      - id: packet_type
        type: u2
      - id: sender
        type: u2
      - id: receiver
        type: u2
      - id: len
        type: u2
      - id: tlm
        size: len
        type:
          switch-on: (sender << 16) | packet_type
          cases:
            0x24216: general_tlm
            0x24246: uhf_beacon
            0x4DE21: ps_regular_telemetry
            0x4ED21: ps_regular_telemetry_5ch
            0x4DF25: regular_telemetry_6u
            0x1C1C1C: pl_main_beacon
            0x1C1C1D: pl_alt_beacon
            0x1D1C1D: pl_alt_beacon
            0x1C1033: sbc_beacon
            0x1C0876: attitude
            0x1D0847: mfs_digital
            0x1D0881: echo
            0x1D0849: chat_stored
            0x1D084A: chat_replay_end
    instances:
      pl_msgid:
        value: '(sender == 0x1c or sender == 0x1d) ? packet_type : 0'
        doc: msgid of a packet from either payload supervisor, 0 for other senders

  general_tlm:
    seq:
      - id: ps
        type: ps_regular_telemetry
      - id: t_amp
        type: u1
        doc: |
          UHF amplifier temperature (degree C)
      - id: t_uhf
        type: u1
        doc: |
          UHF temperature (degree C)
      - id: rssi_rx
        type: s2be
        doc: |
          RX rssi
      - id: pf
        type: u1
        doc: |
          Direct radiation power
      - id: pb
        type: u1
        doc: |
          Back radiation power
      - id: nres_uhf
        type: u1
        doc: |
          Number of UHF reboots
      - id: fl_uhf
        type: u1
        doc: |
          UHF flags
      - id: time_uhf
        type: u4
        doc: |
          Time of last UHF telemetry
      - id: uptime_uhf
        type: u4
        doc: |
          UHF Uptime in seconds
      - id: current_uhf
        type: u2
        doc: |
          UHF current consumption
      - id: uuhf
        type: u2
        doc: |
          UHF voltage (mV)

  uhf_beacon:
    seq:
      - id: t_amp
        type: s1
        doc: |
          UHF amplifier temperature (degree C)
      - id: t_uhf
        type: s1
        doc: |
          UHF temperature (deg. C)
      - id: rss_rx
        type: u1
        doc: |
          Received singal strength indicator (negative)
      - id: rssi_idle
        type: u1
        doc: |
          Noise idle RSSI level (negative)
      - id: pf
        type: s1
        doc: |
          Forward wave power (dBm)
      - id: pb
        type: s1
        doc: |
          Reflected wave powe (dBm)
      - id: nres_uhf
        type: u1
        doc: |
          UHF reset counter
      - id: fl_uhf
        type: u1
        doc: |
          UHF service flags
      - id: time_uhf
        type: u4
        doc: |
          UHF timestamp
      - id: uptime_uhf
        type: u4
        doc: |
          Uptime (seconds)
      - id: rxbitrate
        type: u4
        doc: |
          Uplink bitrate
      - id: current_uhf
        type: u2
        doc: |
          UHF consumption current
      - id: uuhf
        type: u2
        doc: |
          UHF voltage (mV)
      - id: sch_reserved
        type: b1
        doc: |
          reserved
      - id: backup_sch_active
        type: b1
        doc: |
          Backup schedule execution in progress
      - id: reset_during_sch
        type: b1
        doc: |
          Reboot occured during schedule execution
      - id: num_active_schedules
        type: b5
        doc: |
          Number of Active Schedules in executor

  ps_regular_telemetry_5ch:
    seq:
      - id: usb1
        type: u2
        doc: |
          Voltage SB 1 (mV)
      - id: usb2
        type: u2
        doc: |
          Voltage SB 2 (mV)
      - id: usb3
        type: u2
        doc: |
          Voltage SB 3 (mV)
      - id: isb1
        type: u2
        doc: |
          SB1 current (mA)
      - id: isb2
        type: u2
        doc: |
          SB2 current (mA)
      - id: isb3
        type: u2
        doc: |
          SB3 current (mA)
      - id: iab
        type: s2
        doc: |
          Battery current (mA)
      - id: ich1
        type: u2
        doc: |
          Channel 1 current (mA)
      - id: ich2
        type: u2
        doc: |
          Channel 2 current (mA)
      - id: ich3
        type: u2
        doc: |
          Channel 3 current (mA)
      - id: ich4
        type: u2
        doc: |
          Channel 4 current (mA)
      - id: ich5
        type: u2
        doc: |
          Channel 5 current (mA)
      - id: t1_pw
        type: s2
        doc: |
          Battery temperature 1 (degree C)
      - id: t2_pw
        type: s2
        doc: |
          Battery temperature 2 (degree C)
      - id: t3_pw
        type: s2
        doc: |
          Battery temperature 3 (degree C)
      - id: t4_pw
        type: s2
        doc: |
          Battery temperature 4 (degree C)
      - id: flags1
        type: u1
        doc: |
          uab_crit:
            Flag "The battery is discharged to a critical level"
          uab_min:
            Flag "The battery is discharged to a minimal level"
          heater2_manual:
            Heater manual control flag 2
          heater1_manual:
            Heater manual control flag 1
          heater2_on:
            Heater enable flag 2
          heater1_on:
            Heater enable flag 1
          tab_max:
            Maximum temperature exceeded flag
          tab_min:
            "Low battery temperature" flag
      - id: flags2
        type: u1
        doc: |
          channelon5:
            Channel 5 status flag
          channelon4:
            Channel 4 status flag
          channelon3:
            Channel 3 status flag
          channelon2:
            Channel 2 status flag
          channelon1:
            Channel 1 status flag
          ich_limit5:
            Excess current flag for channel 5
          ich_limit4:
            Excess current flag for channel 4
          ich_limit3:
            Excess current flag for channel 3
      - id: flags3
        type: u1
        doc: |
          0-4 bit - reserved:
          ich_limit2:
            Excess current flag for channel 2
          ich_limit1:
            Excess current flag for channel 1
          7 bit - charger:
            Flag of presence of voltage at the charging connector
      - id: reserved1
        type: u1
        doc: |
      - id: uab
        type: u2
        doc: |
          Battery voltage (mV)
      - id: reg_tel_id
        type: u4
        doc: |
          PS telemetry number
      - id: time
        type: u4
        doc: |
          time of last PS telemetry
      - id: nres_ps
        type: u1
        doc: |
          Number of PS reboots
      - id: fl_ps
        type: u1
        doc: |
          ps flags

  regular_telemetry_6u:
    seq:
      - id: usb1
        type: u2
        doc: |
          Voltage SB 1 (mV)
      - id: usb2
        type: u2
        doc: |
          Voltage SB 2 (mV)
      - id: usb3
        type: u2
        doc: |
          Voltage SB 3 (mV)
      - id: isb1
        type: u2
        doc: |
          SB1 current (mA)
      - id: isb2
        type: u2
        doc: |
          SB2 current (mA)
      - id: isb3
        type: u2
        doc: |
          SB3 current (mA)
      - id: iab
        type: s2
        doc: |
          Battery current (mA)
      - id: uab
        type: u2
        doc: |
          Voltage on cell 1 (mA)
      - id: uab1
        type: u2
        doc: |
          Voltage on cell 1 (mA)
      - id: uab2
        type: u2
        doc: |
          Voltage on cell 2 (mA)
      - id: t1_pw
        type: s2
        doc: |
          Battery temperature 1 (degree C)
      - id: t2_pw
        type: s2
        doc: |
          Battery temperature 2 (degree C)
      - id: capacity
        type: u1
        doc: |
          Capacity
      - id: channel_status_ch1
        type: b1
        doc: |
          Channel on/off status
      - id: channel_status_ch2
        type: b1
        doc: |
          Channel on/off status
      - id: channel_status_ch3
        type: b1
        doc: |
          Channel on/off status
      - id: channel_status_ch4
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch5
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch6
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch7
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch8
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch9
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch10
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch11
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch12
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch13
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch14
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch15
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch16
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch17
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch18
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch19
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch20
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch21
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch22
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch23
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch24
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch25
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch26
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch27
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch28
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch29
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_ch30
        type: b1
        doc: |
          Channel on/off
      - id: channel_status_reserved
        type: b2
        doc: |
          reserved
      - id: flags1
        type: u1
        doc: |
          uab_crit:
            Flag "The battery is discharged to a critical level"
          uab_min:
            Flag "The battery is discharged to a minimal level"
          heater2_manual:
            Heater manual control flag 2
          heater1_manual:
            Heater manual control flag 1
          heater2_on:
            Heater enable flag 2
          heater1_on:
            Heater enable flag 1
          tab_max:
            Maximum temperature exceeded flag
          tab_min:
            "Low battery temperature" flag
      - id: flags2
        type: u1
        doc: |
          channelon4:
            Channel 4 status flag
          channelon3:
            Channel 3 status flag
          channelon2:
            Channel 2 status flag
          channelon1:
            Channel 1 status flag
          ich_limit4:
            Excess current flag for channel 4
          ich_limit3:
            Excess current flag for channel 3
          ich_limit2:
            Excess current flag for channel 2
          ich_limit1:
            Excess current flag for channel 1
      - id: flags3
        type: u1
        doc: |
          0-6 bit - reserved:
          7 bit - charger:
            Flag of presence of voltage at the charging connector
      - id: reserved1
        type: u1
        doc: |
      - id: reg_tel_id
        type: u4
        doc: |
          PS telemetry number
      - id: time
        type: u4
        doc: |
          time of last PS telemetry
      - id: nres_ps
        type: u1
        doc: |
          Number of PS reboots
      - id: fl_ps
        type: u1
        doc: |
          ps flags

  ps_regular_telemetry:
    seq:
      - id: usb1
        type: u2
        doc: |
          Voltage SB 1 (mV)
      - id: usb2
        type: u2
        doc: |
          Voltage SB 2 (mV)
      - id: usb3
        type: u2
        doc: |
          Voltage SB 3 (mV)
      - id: isb1
        type: u2
        doc: |
          SB1 current (mA)
      - id: isb2
        type: u2
        doc: |
          SB2 current (mA)
      - id: isb3
        type: u2
        doc: |
          SB3 current (mA)
      - id: iab
        type: s2
        doc: |
          Battery current (mA)
      - id: ich1
        type: u2
        doc: |
          Channel 1 current (mA)
      - id: ich2
        type: u2
        doc: |
          Channel 2 current (mA)
      - id: ich3
        type: u2
        doc: |
          Channel 3 current (mA)
      - id: ich4
        type: u2
        doc: |
          Channel 4 current (mA)
      - id: t1_pw
        type: s2
        doc: |
          Battery temperature 1 (degree C)
      - id: t2_pw
        type: s2
        doc: |
          Battery temperature 2 (degree C)
      - id: t3_pw
        type: s2
        doc: |
          Battery temperature 3 (degree C)
      - id: t4_pw
        type: s2
        doc: |
          Battery temperature 4 (degree C)
      - id: flags1
        type: u1
        doc: |
          uab_crit:
            Flag "The battery is discharged to a critical level"
          uab_min:
            Flag "The battery is discharged to a minimal level"
          heater2_manual:
            Heater manual control flag 2
          heater1_manual:
            Heater manual control flag 1
          heater2_on:
            Heater enable flag 2
          heater1_on:
            Heater enable flag 1
          tab_max:
            Maximum temperature exceeded flag
          tab_min:
            "Low battery temperature" flag
      - id: flags2
        type: u1
        doc: |
          channelon4:
            Channel 4 status flag
          channelon3:
            Channel 3 status flag
          channelon2:
            Channel 2 status flag
          channelon1:
            Channel 1 status flag
          ich_limit4:
            Excess current flag for channel 4
          ich_limit3:
            Excess current flag for channel 3
          ich_limit2:
            Excess current flag for channel 2
          ich_limit1:
            Excess current flag for channel 1
      - id: flags3
        type: u1
        doc: |
          0-6 bit - reserved:
          7 bit - charger:
            Flag of presence of voltage at the charging connector
      - id: reserved1
        type: u1
        doc: |
      - id: uab
        type: u2
        doc: |
          Battery voltage (mV)
      - id: reg_tel_id
        type: u4
        doc: |
          PS telemetry number
      - id: time
        type: u4
        doc: |
          time of last PS telemetry
      - id: nres_ps
        type: u1
        doc: |
          Number of PS reboots
      - id: fl_ps
        type: u1
        doc: |
          ps flags

  pl_beacon_head:
    doc: Common header for payload supervisor beacons
    seq:
      - id: timestamp
        type: u4
        doc: Supervisor time, Unix seconds
      - id: last_gs_contact
        type: u4
        doc: Time of the last ground station command, Unix seconds, 0 if none
      - id: status_flags
        type: u1
      - id: nodes_present
        type: u1
        doc: Bit mask of the MCU cluster nodes present on the bus
      - id: muxpos
        type: u1
        doc: Node UART multiplexer position
      - id: node_pwr_status
        type: u1
        doc: Bit mask of powered nodes
      - id: node_rst_status
        type: u1
        doc: Bit mask of nodes held in reset
      - id: cluster_tx_bytes
        type: u4
        doc: Bytes sent on the node UART since boot
      - id: cluster_rx_bytes
        type: u4
        doc: Bytes received on the node UART since boot
      - id: sbc_last_reply
        type: u4
        doc: Time of the last spectrometer reply, Unix seconds, 0 if none
      - id: log_sequence
        type: u4
        doc: Sequence number of the last entry written to the flash log
      - id: active_schedules
        type: u1
      - id: scheduler_queue_len
        type: u1
      - id: bus_current
        type: u2
        doc: Supervisor bus current (mA)
      - id: bus_current_max
        type: u2
        doc: Peak bus current since the previous beacon (mA)
    instances:
      safe_mode:
        value: status_flags & 1
        doc: Supervisor detected a fault and entered safe mode
      low_power:
        value: (status_flags >> 1) & 1
        doc: Last battery reading below the low power threshold
      time_lock:
        value: (status_flags >> 2) & 1
        doc: Supervisor clock matched the UHF clock within 1 s at the last sync
      overcurrent:
        value: (status_flags >> 3) & 1
        doc: Current sensor safety tripped at the last reading
      orbit_valid:
        value: (status_flags >> 4) & 1
        doc: Stored orbit data is valid and the last orbit update was successful
      sstv_event:
        value: (status_flags >> 5) & 1
        doc: SSTV scheduler active and the last transmission was successful
      sstv_held:
        value: (status_flags >> 6) & 1
        doc: SSTV transmission was held back by geofencing
      speed_step:
        value: (status_flags >> 7) & 1
        doc: Automatic UHF bitrate step by station elevation is enabled

  pl_main_beacon:
    doc: Primary payload supervisor (0x1C) beacon, msgid 0x1C1C
    seq:
      - id: head
        type: pl_beacon_head
      - id: adcs_rate_x
        type: f4
        doc: Angular rate from the ADCS (deg/s)
      - id: adcs_rate_y
        type: f4
        doc: Angular rate from the ADCS (deg/s)
      - id: adcs_rate_z
        type: f4
        doc: Angular rate from the ADCS (deg/s)
      - id: adcs_mag_x
        type: f4
        doc: Magnetic field from the ADCS (nT)
      - id: adcs_mag_y
        type: f4
        doc: Magnetic field from the ADCS (nT)
      - id: adcs_mag_z
        type: f4
        doc: Magnetic field from the ADCS (nT)
      - id: adcs_flags
        type: u1
      - id: adcs_last_bdot
        type: u4
        doc: Time of the last B-dot started by the automatic rate trigger, Unix seconds, 0 if none
    instances:
      adcs_on:
        value: adcs_flags & 1
        doc: ADCS answered the last telemetry request
      adcs_valid:
        value: (adcs_flags >> 1) & 1
        doc: All six ADCS values were valid in the last answer
      adcs_bdot:
        value: (adcs_flags >> 2) & 1
        doc: B-dot started by the rate trigger, repeat lockout active

  pl_alt_beacon:
    doc: Secondary payload supervisor (0x1D) beacon, msgid 0x1C1D
    seq:
      - id: head
        type: pl_beacon_head
      - id: mfs_flags
        type: u1
        doc: Message from space status flags
      - id: mfs_cached
        type: u1
        doc: Message entries in the cache
      - id: mfs_sent
        type: u2
        doc: Messages sent since boot
      - id: mfs_failed
        type: u2
        doc: Messages failed since boot
      - id: mfs_next_id
        type: u2
        doc: Next pending message entry, 0 if none
      - id: mfs_next_slot
        type: u4
        doc: Time of the next message, Unix seconds, 0 if none
      - id: sstv_state
        type: u1
        doc: SSTV event state, 0 none, 1 waiting, 2 running, 3 over
      - id: sstv_flags
        type: u1
      - id: sstv_next_file
        type: u1
        doc: Next SSTV event image file
      - id: sstv_sent
        type: u2
        doc: SSTV event images sent since boot
      - id: sstv_refused
        type: u2
        doc: SSTV event transmissions refused since boot
      - id: sstv_out_of_area
        type: u2
        doc: SSTV event transmissions skipped outside the allowed area since boot
      - id: sstv_last_tx
        type: u4
        doc: Time of the last SSTV event transmission, Unix seconds, 0 if none
    instances:
      mfs_enabled:
        value: mfs_flags & 1
      mfs_ready:
        value: (mfs_flags >> 1) & 1
        doc: Message log cursor is known
      mfs_scanning:
        value: (mfs_flags >> 2) & 1
      mfs_locked:
        value: (mfs_flags >> 3) & 1
        doc: UHF telnet locked by another user
      mfs_ax25:
        value: (mfs_flags >> 4) & 1
        doc: Digital message window is open
      mfs_more:
        value: (mfs_flags >> 5) & 1
      mfs_on_air:
        value: (mfs_flags >> 6) & 1
      mfs_replay:
        value: (mfs_flags >> 7) & 1
      sstv_set:
        value: sstv_flags & 1
      sstv_area:
        value: (sstv_flags >> 1) & 1
      sstv_grid:
        value: (sstv_flags >> 2) & 1
      sstv_fix:
        value: (sstv_flags >> 3) & 1
      sstv_on_air:
        value: (sstv_flags >> 4) & 1

  sbc_beacon:
    doc: |
      Gamma spectrometer beacon, msgid 0x1033,
    seq:
      - id: flags
        type: u1
      - id: interval_ms
        type: u4
        doc: Time since the previous POLL (ms)
      - id: counts_raw
        type: u24
        doc: Accepted events since the previous POLL
      - id: triggers_raw
        type: u24
        doc: Trigger edges since the previous POLL
      - id: n_bands
        type: u1
      - id: band_raw
        type: u24
        repeat: expr
        repeat-expr: 8
        doc: Counts per band since the previous POLL
      - id: hv_temp_raw
        type: s2
        doc: 0.1 degree C
      - id: amp_temp_raw
        type: s2
        doc: 0.1 degree C
      - id: sipm_temp_raw
        type: s2
        doc: 0.1 degree C
      - id: mcu_temp_raw
        type: s2
        doc: 0.1 degree C
      - id: vbias
        type: u2
        doc: SiPM bias voltage (mV)
      - id: pot_hv
        type: u1
      - id: pot_amp
        type: u1
      - id: pot_det
        type: u1
      - id: rest_mv_raw
        type: u2
        doc: Preamp output between pulses (0.1 mV).
      - id: rest_noise_raw
        type: u1
        doc: Preamp rest output std. dev (0.1 mV).
      - id: baseline_cps
        type: u2
        doc: Trigger rate baseline
      - id: product_id
        type: u2
      - id: product_len
        type: u2
      - id: product_age_ms
        type: u4
      - id: light_xn
        type: u2
        doc: Blue channel light reading
      - id: light_xp
        type: u2
        doc: Blue channel light reading
      - id: light_yn
        type: u2
        doc: Blue channel light reading
      - id: light_yp
        type: u2
        doc: Blue channel light reading
      - id: light_zn
        type: u2
        doc: Blue channel light reading
      - id: light_zp
        type: u2
        doc: Blue channel light reading
      - id: below_threshold_raw
        type: u24
        doc: Events under the digital threshold since the previous POLL
      - id: pileup_raw
        type: u24
        doc: Events rejected as pile-up since the previous POLL
      - id: live_ms
        type: u4
        doc: Measured live time since the previous POLL (ms)
      - id: stat_triggers
        type: u4
      - id: stat_accepted
        type: u4
      - id: stat_below_threshold
        type: u4
      - id: stat_pileup
        type: u4
      - id: stat_busy
        type: u4
      - id: stat_live_ms
        type: u4
      - id: stat_edge_delay
        type: u4
        repeat: expr
        repeat-expr: 8
        doc: Debug information
      - id: tlm_uptime
        type: u4
        doc: Spectrometer uptime (s)
      - id: tlm_flags
        type: u1
      - id: tlm_total_counts
        type: u4
    instances:
      sensing:
        value: (flags >> 0) & 1
      event:
        value: (flags >> 1) & 1
      product_ready:
        value: (flags >> 2) & 1
      saturated:
        value: (flags >> 3) & 1
      drift_step:
        value: (flags >> 4) & 1
      diag_mode:
        value: (flags >> 5) & 1
      frozen:
        value: (flags >> 6) & 1
      hv_trip:
        value: (flags >> 7) & 1
        doc: HV safety tripped, SiPM bias is off
      rest_mv:
        value: rest_mv_raw * 0.1
        doc: mV
      rest_noise_mv:
        value: rest_noise_raw * 0.1
        doc: mV
      counts:
        value: counts_raw.value
      triggers:
        value: triggers_raw.value
      below_threshold:
        value: below_threshold_raw.value
      pileup:
        value: pileup_raw.value
      band0:
        value: band_raw[0].value
      band1:
        value: band_raw[1].value
      band2:
        value: band_raw[2].value
      band3:
        value: band_raw[3].value
      band4:
        value: band_raw[4].value
      band5:
        value: band_raw[5].value
      band6:
        value: band_raw[6].value
      band7:
        value: band_raw[7].value
      hv_temp:
        value: hv_temp_raw * 0.1
        doc: degree C
      amp_temp:
        value: amp_temp_raw * 0.1
        doc: degree C
      sipm_temp:
        value: sipm_temp_raw * 0.1
        doc: degree C
      mcu_temp:
        value: mcu_temp_raw * 0.1
        doc: degree C
      stat_edge_delay0:
        value: stat_edge_delay[0]
      stat_edge_delay1:
        value: stat_edge_delay[1]
      stat_edge_delay2:
        value: stat_edge_delay[2]
      stat_edge_delay3:
        value: stat_edge_delay[3]
      stat_edge_delay4:
        value: stat_edge_delay[4]
      stat_edge_delay5:
        value: stat_edge_delay[5]
      stat_edge_delay6:
        value: stat_edge_delay[6]
      stat_edge_delay7:
        value: stat_edge_delay[7]
      tlm_sensing:
        value: (tlm_flags >> 0) & 1
      tlm_event:
        value: (tlm_flags >> 1) & 1
      tlm_product_ready:
        value: (tlm_flags >> 2) & 1
      tlm_drift_compensation:
        value: (tlm_flags >> 3) & 1
      tlm_diag_mode:
        value: (tlm_flags >> 4) & 1
      tlm_frozen:
        value: (tlm_flags >> 5) & 1
      tlm_hv_trip:
        value: (tlm_flags >> 6) & 1

  u24:
    seq:
      - id: lo
        type: u2
      - id: hi
        type: u1
    instances:
      value:
        value: lo | (hi << 16)

  attitude:
    doc: |
      TRIAD attitude solution, q in spacecraft body frame, msgid 0x0876
    seq:
      - id: time
        type: u4
        doc: Sample time, Unix seconds
      - id: flags
        type: u2
      - id: frame
        type: u1
        doc: Reference frame of r, v and q, 0 J2000, 1 ITRF
      - id: point_status
        type: u1
        doc: Pointing loop status bits, 0 running, 1 coils, 2 sample, 3 sun mode, 4 fresh sun, 5 coil limit
      - id: set_id
        type: u2
        doc: Orbital element set in use
      - id: r_x
        type: f4
        doc: Position (km)
      - id: r_y
        type: f4
      - id: r_z
        type: f4
      - id: v_x
        type: f4
        doc: Velocity (km/s)
      - id: v_y
        type: f4
      - id: v_z
        type: f4
      - id: q_w
        type: f4
      - id: q_x
        type: f4
      - id: q_y
        type: f4
      - id: q_z
        type: f4
      - id: sun_x_raw
        type: s2
        doc: Sun unit vector in body axes, times 10000
      - id: sun_y_raw
        type: s2
      - id: sun_z_raw
        type: s2
      - id: mag_x_raw
        type: s2
        doc: Calibrated magnetic field in body axes (0.01 uT)
      - id: mag_y_raw
        type: s2
      - id: mag_z_raw
        type: s2
      - id: rate_x_raw
        type: s2
        doc: Angular rate in body axes (0.001 deg/s)
      - id: rate_y_raw
        type: s2
      - id: rate_z_raw
        type: s2
      - id: field_ref_raw
        type: u2
        doc: Model field magnitude (0.01 uT)
      - id: field_check_raw
        type: s2
        doc: Measured field to sun angle (field-sun plane) minus the model (0.01 deg)
      - id: field_sun_angle
        type: u1
        doc: Field to sun angle (field-sun plane) (deg)
      - id: nadir_angle
        type: u1
        doc: Angle of the Z- face from nadir (deg), 255 unknown
    instances:
      orbit:
        value: flags & 1
        doc: r and v are valid
      mag:
        value: (flags >> 1) & 1
        doc: mag and rate are valid
      light:
        value: (flags >> 2) & 1
        doc: light sensors are valid
      sun_valid:
        value: (flags >> 3) & 1
        doc: sun vector esimated from light sensors is valid
      triad:
        value: (flags >> 4) & 1
        doc: q is a valid TRIAD solution
      eclipse:
        value: (flags >> 5) & 1
        doc: Satellite in Earth shadow according to the model
      angle:
        value: (flags >> 6) & 1
        doc: Field and sun too close for TRIAD, no q
      rate_high:
        value: (flags >> 7) & 1
        doc: Rate too high, q computed but invalid
      bdot:
        value: (flags >> 8) & 1
        doc: B-dot active, q computed but invalid
      point_sample:
        value: (flags >> 9) & 1
        doc: Field and rate come from the last pointing loop cycle
      eop:
        value: (flags >> 10) & 1
        doc: UT1-UTC or pole settings are not 0
      run:
        value: (flags >> 11) & 1
        doc: Solution from a commanded attitude run
      now:
        value: (flags >> 12) & 1
        doc: Sample computed on request
      albedo:
        value: (flags >> 13) & 1
        doc: 2nd TRIAD pass (albedo correction) was used
      sun_x:
        value: sun_x_raw * 0.0001
      sun_y:
        value: sun_y_raw * 0.0001
      sun_z:
        value: sun_z_raw * 0.0001
      mag_x:
        value: mag_x_raw * 0.01
        doc: uT
      mag_y:
        value: mag_y_raw * 0.01
        doc: uT
      mag_z:
        value: mag_z_raw * 0.01
        doc: uT
      rate_x:
        value: rate_x_raw * 0.001
        doc: deg/s
      rate_y:
        value: rate_y_raw * 0.001
        doc: deg/s
      rate_z:
        value: rate_z_raw * 0.001
        doc: deg/s
      field_ref:
        value: field_ref_raw * 0.01
        doc: uT
      field_check:
        value: field_check_raw * 0.01
        doc: deg

  mfs_digital:
    doc: Message from space digital entry, msgid 0x0847
    seq:
      - id: id
        type: u2
        doc: Entry id
      - id: text
        type: str
        encoding: ASCII
        terminator: 0
        eos-error: false

  echo:
    doc: |
      Echo of a ground station message, msgid 0x0881. Messages starting with
      0xC2 are yksa-chat format 2.
    seq:
      - id: magic
        type: u1
      - id: chat
        type: chat_body
        if: magic == 0xc2
      - id: data
        size-eos: true
        if: magic != 0xc2

  chat_key:
    doc: Ordering key for a chat message
    seq:
      - id: sequence
        type: u4
      - id: page
        type: u1
      - id: offset
        type: u1

  chat_stored:
    doc: Replayed chat message, msgid 0x0849
    seq:
      - id: key
        type: chat_key
      - id: stored_time
        type: u4
        doc: Time the message was stored, Unix seconds
      - id: magic
        type: u1
      - id: chat
        type: chat_body
        if: magic == 0xc2

  chat_replay_end:
    doc: End of a chat replay, msgid 0x084A
    seq:
      - id: count
        type: u1
        doc: Messages sent in this replay
      - id: more
        type: u1
        doc: Replay stopped before the last stored message
      - id: last
        type: chat_key
        doc: Key of the last message sent

  chat_body:
    doc: yksa-chat format 2 after the 0xC2 magic byte
    seq:
      - id: seq
        type: u2
        doc: Sender sequence number
      - id: from_len
        type: u1
      - id: to_len
        type: u1
        doc: 0 for a message to everyone
      - id: from_call
        type: str
        encoding: UTF-8
        size: from_len
      - id: to_call
        type: str
        encoding: UTF-8
        size: to_len
      - id: text
        type: str
        encoding: UTF-8
        size-eos: true
