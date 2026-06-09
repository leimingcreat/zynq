set_property PACKAGE_PIN H15 [get_ports PL_LED0]
set_property IOSTANDARD LVCMOS33 [get_ports PL_LED0]
set_property SLEW SLOW [get_ports PL_LED0]


set_property PACKAGE_PIN L14 [get_ports {EMIO_KEY_tri_io[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {EMIO_KEY_tri_io[0]}]

create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 2048 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list system_i/processing_system7_0/inst/FCLK_CLK0]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 25 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {system_i/stream_tlaster_0/inst/count[0]} {system_i/stream_tlaster_0/inst/count[1]} {system_i/stream_tlaster_0/inst/count[2]} {system_i/stream_tlaster_0/inst/count[3]} {system_i/stream_tlaster_0/inst/count[4]} {system_i/stream_tlaster_0/inst/count[5]} {system_i/stream_tlaster_0/inst/count[6]} {system_i/stream_tlaster_0/inst/count[7]} {system_i/stream_tlaster_0/inst/count[8]} {system_i/stream_tlaster_0/inst/count[9]} {system_i/stream_tlaster_0/inst/count[10]} {system_i/stream_tlaster_0/inst/count[11]} {system_i/stream_tlaster_0/inst/count[12]} {system_i/stream_tlaster_0/inst/count[13]} {system_i/stream_tlaster_0/inst/count[14]} {system_i/stream_tlaster_0/inst/count[15]} {system_i/stream_tlaster_0/inst/count[16]} {system_i/stream_tlaster_0/inst/count[17]} {system_i/stream_tlaster_0/inst/count[18]} {system_i/stream_tlaster_0/inst/count[19]} {system_i/stream_tlaster_0/inst/count[20]} {system_i/stream_tlaster_0/inst/count[21]} {system_i/stream_tlaster_0/inst/count[22]} {system_i/stream_tlaster_0/inst/count[23]} {system_i/stream_tlaster_0/inst/count[24]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 25 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {system_i/stream_tlaster_0/inst/valid_count[0]} {system_i/stream_tlaster_0/inst/valid_count[1]} {system_i/stream_tlaster_0/inst/valid_count[2]} {system_i/stream_tlaster_0/inst/valid_count[3]} {system_i/stream_tlaster_0/inst/valid_count[4]} {system_i/stream_tlaster_0/inst/valid_count[5]} {system_i/stream_tlaster_0/inst/valid_count[6]} {system_i/stream_tlaster_0/inst/valid_count[7]} {system_i/stream_tlaster_0/inst/valid_count[8]} {system_i/stream_tlaster_0/inst/valid_count[9]} {system_i/stream_tlaster_0/inst/valid_count[10]} {system_i/stream_tlaster_0/inst/valid_count[11]} {system_i/stream_tlaster_0/inst/valid_count[12]} {system_i/stream_tlaster_0/inst/valid_count[13]} {system_i/stream_tlaster_0/inst/valid_count[14]} {system_i/stream_tlaster_0/inst/valid_count[15]} {system_i/stream_tlaster_0/inst/valid_count[16]} {system_i/stream_tlaster_0/inst/valid_count[17]} {system_i/stream_tlaster_0/inst/valid_count[18]} {system_i/stream_tlaster_0/inst/valid_count[19]} {system_i/stream_tlaster_0/inst/valid_count[20]} {system_i/stream_tlaster_0/inst/valid_count[21]} {system_i/stream_tlaster_0/inst/valid_count[22]} {system_i/stream_tlaster_0/inst/valid_count[23]} {system_i/stream_tlaster_0/inst/valid_count[24]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 1 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {system_i/axi_dma_0_M_AXI_S2MM_AWBURST[0]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 1 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list system_i/stream_tlaster_0/inst/start]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk]
