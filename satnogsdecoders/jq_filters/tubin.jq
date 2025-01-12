# Create one datapoint per frame
[{
  fields: {
    msgtype: .mf.msgtype,
    block_length: .mf.block_length,
    target_address: .mf.target_address,
    target_sub_address: .mf.target_sub_address,
    ack_flag: .mf.ack_flag,
    baudrate_flag: .mf.baudrate_flag,
    callsign: .mf.callsign,
    callsign_crc: .mf.callsign_crc,
    scid: .mf.tf.scid,
    version: .mf.tf.version,
    counter: .mf.tf.counter,
    gs_quality_byte: .mf.gs_quality_byte,
    gs_error_marker: .mf.gs_error_marker,
    gs_tnc_temperature: .mf.gs_tnc_temperature
  }
}]

# For every source packet with spid 131
# create another datapoint with historic data
+ [.mf.tf.sp[] | select(.spid == 131) | {
  fields: {
  q_s: (if .tm_aocs_state_estimation_a.esta_q_s == 2147483647 then null else .tm_aocs_state_estimation_a.esta_q_s * 0.000001 end),
  q_x: (if .tm_aocs_state_estimation_a.esta_q_x == 2147483647 then null else .tm_aocs_state_estimation_a.esta_q_x * 0.000001 end),
  q_y: (if .tm_aocs_state_estimation_a.esta_q_y == 2147483647 then null else .tm_aocs_state_estimation_a.esta_q_y * 0.000001 end),
  q_z: (if .tm_aocs_state_estimation_a.esta_q_z == 2147483647 then null else .tm_aocs_state_estimation_a.esta_q_z * 0.000001 end),
  rate_x: (if .tm_aocs_state_estimation_a.esta_rate_x == 32767 then null else .tm_aocs_state_estimation_a.esta_rate_x * 0.001 end),
  rate_y: (if .tm_aocs_state_estimation_a.esta_rate_y == 32767 then null else .tm_aocs_state_estimation_a.esta_rate_y * 0.001 end),
  rate_z: (if .tm_aocs_state_estimation_a.esta_rate_z == 32767 then null else .tm_aocs_state_estimation_a.esta_rate_z * 0.001 end),
  acc_x: (if .tm_aocs_state_estimation_a.esta_acc_x == 32767 then null else .tm_aocs_state_estimation_a.esta_acc_x * 0.001 end),
  acc_y: (if .tm_aocs_state_estimation_a.esta_acc_y == 32767 then null else .tm_aocs_state_estimation_a.esta_acc_y * 0.001 end),
  acc_z: (if .tm_aocs_state_estimation_a.esta_acc_z == 32767 then null else .tm_aocs_state_estimation_a.esta_acc_z * 0.001 end),
  b_sat_x: (if .tm_aocs_state_estimation_a.esta_b_sat_x == 1638350 then null else .tm_aocs_state_estimation_a.esta_b_sat_x * 50 end),
  b_sat_y: (if .tm_aocs_state_estimation_a.esta_b_sat_y == 1638350 then null else .tm_aocs_state_estimation_a.esta_b_sat_y * 50 end),
  b_sat_z: (if .tm_aocs_state_estimation_a.esta_b_sat_z == 1638350 then null else .tm_aocs_state_estimation_a.esta_b_sat_z * 50 end),
  s_sat_x: (if .tm_aocs_state_estimation_a.esta_s_sat_x == 32767 then null else .tm_aocs_state_estimation_a.esta_s_sat_x * 0.001 end),
  s_sat_y: (if .tm_aocs_state_estimation_a.esta_s_sat_y == 32767 then null else .tm_aocs_state_estimation_a.esta_s_sat_y * 0.001 end),
  s_sat_z: (if .tm_aocs_state_estimation_a.esta_s_sat_z == 32767 then null else .tm_aocs_state_estimation_a.esta_s_sat_z * 0.001 end),
  b_tod_x: (if .tm_aocs_state_estimation_a.esta_b_tod_x == 1638350 then null else .tm_aocs_state_estimation_a.esta_b_tod_x * 50 end),
  b_tod_y: (if .tm_aocs_state_estimation_a.esta_b_tod_y == 1638350 then null else .tm_aocs_state_estimation_a.esta_b_tod_y * 50 end),
  b_tod_z: (if .tm_aocs_state_estimation_a.esta_b_tod_z == 1638350 then null else .tm_aocs_state_estimation_a.esta_b_tod_z * 50 end),
  s_tod_x: (if .tm_aocs_state_estimation_a.esta_s_tod_x == 32767 then null else .tm_aocs_state_estimation_a.esta_s_tod_x * 0.001 end),
  s_tod_y: (if .tm_aocs_state_estimation_a.esta_s_tod_y == 32767 then null else .tm_aocs_state_estimation_a.esta_s_tod_y * 0.001 end),
  s_tod_z: (if .tm_aocs_state_estimation_a.esta_s_tod_z == 32767 then null else .tm_aocs_state_estimation_a.esta_s_tod_z * 0.001 end),
  r_x: (if .tm_aocs_state_estimation_a.esta_r_x >= 32767 then null else .tm_aocs_state_estimation_a.esta_r_x * 1 end),
  r_y: (if .tm_aocs_state_estimation_a.esta_r_y >= 32767 then null else .tm_aocs_state_estimation_a.esta_r_y * 1 end),
  r_z: (if .tm_aocs_state_estimation_a.esta_r_z >= 32767 then null else .tm_aocs_state_estimation_a.esta_r_z * 1 end),
  v_x: (if .tm_aocs_state_estimation_a.esta_v_x >= 32767 then null else .tm_aocs_state_estimation_a.esta_v_x * 1 end),
  v_y: (if .tm_aocs_state_estimation_a.esta_v_y >= 32767 then null else .tm_aocs_state_estimation_a.esta_v_y * 1 end),
  v_z: (if .tm_aocs_state_estimation_a.esta_v_z >= 32767 then null else .tm_aocs_state_estimation_a.esta_v_z * 1 end),
  occultation: (if .tm_aocs_state_estimation_a.esta_occultatio == -127 then null else if .tm_aocs_state_estimation_a.esta_occultatio == 0 then "sun" else "eclipse" end end)
  },
  time: (.rtsec + 946681200) | todate
}]
