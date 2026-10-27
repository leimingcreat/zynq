vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_vip_v1_1_8
vlib modelsim_lib/msim/processing_system7_vip_v1_0_10
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/lib_pkg_v1_0_2
vlib modelsim_lib/msim/fifo_generator_v13_2_5
vlib modelsim_lib/msim/lib_fifo_v1_0_14
vlib modelsim_lib/msim/lib_srl_fifo_v1_0_2
vlib modelsim_lib/msim/lib_cdc_v1_0_2
vlib modelsim_lib/msim/axi_datamover_v5_1_24
vlib modelsim_lib/msim/axi_sg_v4_1_13
vlib modelsim_lib/msim/axi_dma_v7_1_23
vlib modelsim_lib/msim/xlconstant_v1_1_7
vlib modelsim_lib/msim/proc_sys_reset_v5_0_13
vlib modelsim_lib/msim/smartconnect_v1_0
vlib modelsim_lib/msim/axi_register_slice_v2_1_22
vlib modelsim_lib/msim/xlconcat_v2_1_4
vlib modelsim_lib/msim/gigantic_mux
vlib modelsim_lib/msim/generic_baseblocks_v2_1_0
vlib modelsim_lib/msim/axi_data_fifo_v2_1_21
vlib modelsim_lib/msim/axi_protocol_converter_v2_1_22

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_8 modelsim_lib/msim/axi_vip_v1_1_8
vmap processing_system7_vip_v1_0_10 modelsim_lib/msim/processing_system7_vip_v1_0_10
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap lib_pkg_v1_0_2 modelsim_lib/msim/lib_pkg_v1_0_2
vmap fifo_generator_v13_2_5 modelsim_lib/msim/fifo_generator_v13_2_5
vmap lib_fifo_v1_0_14 modelsim_lib/msim/lib_fifo_v1_0_14
vmap lib_srl_fifo_v1_0_2 modelsim_lib/msim/lib_srl_fifo_v1_0_2
vmap lib_cdc_v1_0_2 modelsim_lib/msim/lib_cdc_v1_0_2
vmap axi_datamover_v5_1_24 modelsim_lib/msim/axi_datamover_v5_1_24
vmap axi_sg_v4_1_13 modelsim_lib/msim/axi_sg_v4_1_13
vmap axi_dma_v7_1_23 modelsim_lib/msim/axi_dma_v7_1_23
vmap xlconstant_v1_1_7 modelsim_lib/msim/xlconstant_v1_1_7
vmap proc_sys_reset_v5_0_13 modelsim_lib/msim/proc_sys_reset_v5_0_13
vmap smartconnect_v1_0 modelsim_lib/msim/smartconnect_v1_0
vmap axi_register_slice_v2_1_22 modelsim_lib/msim/axi_register_slice_v2_1_22
vmap xlconcat_v2_1_4 modelsim_lib/msim/xlconcat_v2_1_4
vmap gigantic_mux modelsim_lib/msim/gigantic_mux
vmap generic_baseblocks_v2_1_0 modelsim_lib/msim/generic_baseblocks_v2_1_0
vmap axi_data_fifo_v2_1_21 modelsim_lib/msim/axi_data_fifo_v2_1_21
vmap axi_protocol_converter_v2_1_22 modelsim_lib/msim/axi_protocol_converter_v2_1_22

vlog -work xilinx_vip  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/xilinx/Vivado/2020.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"D:/xilinx/Vivado/2020.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/xilinx/Vivado/2020.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/xilinx/Vivado/2020.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93 \
"D:/xilinx/Vivado/2020.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_8  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/94c3/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_10  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_processing_system7_0_0/sim/system_processing_system7_0_0.v" \

vcom -work lib_pkg_v1_0_2  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/0513/hdl/lib_pkg_v1_0_rfs.vhd" \

vlog -work fifo_generator_v13_2_5  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/276e/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_5  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/276e/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_5  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/276e/hdl/fifo_generator_v13_2_rfs.v" \

vcom -work lib_fifo_v1_0_14  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/a5cb/hdl/lib_fifo_v1_0_rfs.vhd" \

vcom -work lib_srl_fifo_v1_0_2  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/51ce/hdl/lib_srl_fifo_v1_0_rfs.vhd" \

vcom -work lib_cdc_v1_0_2  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work axi_datamover_v5_1_24  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/4ab6/hdl/axi_datamover_v5_1_vh_rfs.vhd" \

vcom -work axi_sg_v4_1_13  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/4919/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_23  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/89d8/hdl/axi_dma_v7_1_vh_rfs.vhd" \

vcom -work xil_defaultlib  -93 \
"../../../bd/system/ip/system_axi_dma_0_0/sim/system_axi_dma_0_0.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/proc_common_v3_30_a/hdl/src/vhdl/system_xadc_wiz_0_0_conv_funs_pkg.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/proc_common_v3_30_a/hdl/src/vhdl/system_xadc_wiz_0_0_proc_common_pkg.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/proc_common_v3_30_a/hdl/src/vhdl/system_xadc_wiz_0_0_ipif_pkg.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/proc_common_v3_30_a/hdl/src/vhdl/system_xadc_wiz_0_0_family_support.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/proc_common_v3_30_a/hdl/src/vhdl/system_xadc_wiz_0_0_family.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/proc_common_v3_30_a/hdl/src/vhdl/system_xadc_wiz_0_0_soft_reset.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/proc_common_v3_30_a/hdl/src/vhdl/system_xadc_wiz_0_0_pselect_f.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/axi_lite_ipif_v1_01_a/hdl/src/vhdl/system_xadc_wiz_0_0_address_decoder.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/axi_lite_ipif_v1_01_a/hdl/src/vhdl/system_xadc_wiz_0_0_slave_attachment.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/interrupt_control_v2_01_a/hdl/src/vhdl/system_xadc_wiz_0_0_interrupt_control.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/axi_lite_ipif_v1_01_a/hdl/src/vhdl/system_xadc_wiz_0_0_axi_lite_ipif.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/system_xadc_wiz_0_0_drp_arbiter.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/system_xadc_wiz_0_0_drp_to_axi_stream.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/system_xadc_wiz_0_0_xadc_core_drp.vhd" \
"../../../bd/system/ip/system_xadc_wiz_0_0/system_xadc_wiz_0_0_axi_xadc.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_xadc_wiz_0_0/system_xadc_wiz_0_0.v" \
"../../../bd/system/ip/system_led_blink_0_0/sim/system_led_blink_0_0.v" \
"../../../bd/system/ip/system_stream_tlaster_0_0/sim/system_stream_tlaster_0_0.v" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/sim/bd_919a.v" \

vlog -work xlconstant_v1_1_7  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/fcfc/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_0/sim/bd_919a_one_0.v" \

vcom -work proc_sys_reset_v5_0_13  -93 \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/8842/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib  -93 \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_1/sim/bd_919a_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/c012/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_2/sim/bd_919a_arinsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_3/sim/bd_919a_rinsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_4/sim/bd_919a_awinsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_5/sim/bd_919a_winsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_6/sim/bd_919a_binsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_7/sim/bd_919a_aroutsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_8/sim/bd_919a_routsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_9/sim/bd_919a_awoutsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_10/sim/bd_919a_woutsw_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_11/sim/bd_919a_boutsw_0.sv" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_12/sim/bd_919a_arni_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_13/sim/bd_919a_rni_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_14/sim/bd_919a_awni_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_15/sim/bd_919a_wni_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_16/sim/bd_919a_bni_0.sv" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/ea34/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_17/sim/bd_919a_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/4fd2/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_18/sim/bd_919a_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/8047/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_19/sim/bd_919a_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/b89e/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_20/sim/bd_919a_s00a2s_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_21/sim/bd_919a_sarn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_22/sim/bd_919a_srn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_23/sim/bd_919a_sawn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_24/sim/bd_919a_swn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_25/sim/bd_919a_sbn_0.sv" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/7005/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_26/sim/bd_919a_m00s2a_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_27/sim/bd_919a_m00arn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_28/sim/bd_919a_m00rn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_29/sim/bd_919a_m00awn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_30/sim/bd_919a_m00wn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_31/sim/bd_919a_m00bn_0.sv" \

vlog -work smartconnect_v1_0  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/7bd7/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -sv -L axi_vip_v1_1_8 -L processing_system7_vip_v1_0_10 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_32/sim/bd_919a_m00e_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_33/sim/bd_919a_m01s2a_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_34/sim/bd_919a_m01arn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_35/sim/bd_919a_m01rn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_36/sim/bd_919a_m01awn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_37/sim/bd_919a_m01wn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_38/sim/bd_919a_m01bn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_39/sim/bd_919a_m01e_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_40/sim/bd_919a_m02s2a_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_41/sim/bd_919a_m02arn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_42/sim/bd_919a_m02rn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_43/sim/bd_919a_m02awn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_44/sim/bd_919a_m02wn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_45/sim/bd_919a_m02bn_0.sv" \
"../../../bd/system/ip/system_smartconnect_0_0/bd_0/ip/ip_46/sim/bd_919a_m02e_0.sv" \

vlog -work axi_register_slice_v2_1_22  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/af2c/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_smartconnect_0_0/sim/system_smartconnect_0_0.v" \

vcom -work xil_defaultlib  -93 \
"../../../bd/system/ip/system_rst_ps7_0_100M_1/sim/system_rst_ps7_0_100M_1.vhd" \

vlog -work xlconcat_v2_1_4  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/4b67/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_xlconcat_0_0/sim/system_xlconcat_0_0.v" \
"../../../bd/system/ip/system_axi_stream_tlaster_w_0_0/sim/system_axi_stream_tlaster_w_0_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/sim/bd_d5b8.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_0/sim/bd_d5b8_ila_lib_0.v" \

vlog -work gigantic_mux  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/d322/hdl/gigantic_mux_v1_0_cntr.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_1/bd_d5b8_g_inst_0_gigantic_mux.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_1/sim/bd_d5b8_g_inst_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_2/sim/bd_d5b8_slot_0_aw_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_3/sim/bd_d5b8_slot_0_w_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_4/sim/bd_d5b8_slot_0_b_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_5/sim/bd_d5b8_slot_0_ar_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_6/sim/bd_d5b8_slot_0_r_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_7/sim/bd_d5b8_slot_2_aw_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_8/sim/bd_d5b8_slot_2_w_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_9/sim/bd_d5b8_slot_2_b_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_10/sim/bd_d5b8_slot_2_ar_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/bd_0/ip/ip_11/sim/bd_d5b8_slot_2_r_0.v" \
"../../../bd/system/ip/system_system_ila_0_0/sim/system_system_ila_0_0.v" \
"../../../bd/system/sim/system.v" \

vlog -work generic_baseblocks_v2_1_0  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/b752/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_data_fifo_v2_1_21  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/54c0/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_protocol_converter_v2_1_22  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../hello_world.srcs/sources_1/bd/system/ipshared/5cee/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/34f8/hdl" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/25b7/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/896c/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/1b7e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/122e/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/b205/hdl/verilog" "+incdir+../../../../hello_world.srcs/sources_1/bd/system/ipshared/c968/hdl/verilog" "+incdir+D:/xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"../../../bd/system/ip/system_auto_pc_0/sim/system_auto_pc_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

