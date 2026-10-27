# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct F:\ZYNQ\Embedded_System\navigator_v2\7010\1_hello_world\vitis\system_wrapper\platform.tcl
# 
# OR launch xsct and run below command.
# source F:\ZYNQ\Embedded_System\navigator_v2\7010\1_hello_world\vitis\system_wrapper\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {system_wrapper}\
-hw {F:\ZYNQ\Embedded_System\navigator_v2\7010\1_hello_world\vitis\system_wrapper.xsa}\
-fsbl-target {psu_cortexa53_0} -out {F:/ZYNQ/Embedded_System/navigator_v2/7010/1_hello_world/vitis}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {system_wrapper}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
platform generate
platform active {system_wrapper}
platform config -updatehw {F:/ZYNQ/Embedded_System/navigator_v2/7010/1_hello_world/vitis/system_wrapper.xsa}
platform generate
platform clean
platform generate
platform active {system_wrapper}
platform config -updatehw {F:/ZYNQ/Embedded_Vitis/navigator_v2/7010/1_hello_world/vitis/system_wrapper.xsa}
platform clean
bsp reload
catch {bsp regenerate}
platform generate
platform clean
platform generate
platform active {system_wrapper}
platform config -updatehw {C:/Users/Administrator/Desktop/1_hello_world/vitis/system_wrapper_nwe.xsa}
platform config -updatehw {C:/Users/Administrator/Desktop/1_hello_world/vitis/system_wrapper_nwe.xsa}
platform generate
domain active {zynq_fsbl}
bsp reload
domain active {standalone_ps7_cortexa9_0}
bsp reload
platform clean
platform generate
bsp setlib -name lwip211 -ver 1.3
bsp config ip_default_ttl "255"
bsp config lwip_tcp "false"
bsp config lwip_tcp "true"
bsp config dhcp_does_arp_check "false"
bsp removelib -name lwip211
bsp reload
bsp reload
bsp setlib -name lwip211 -ver 1.3
bsp config api_mode "RAW_API"
bsp config lwip_tcp_keepalive "false"
bsp config socket_mode_thread_prio "0"
bsp config socket_mode_thread_prio "2"
bsp config dhcp_does_arp_check "false"
bsp write
bsp reload
catch {bsp regenerate}
platform generate -domains standalone_ps7_cortexa9_0 
platform clean
platform active {system_wrapper}
platform config -updatehw {C:/Users/Administrator/Desktop/1_hello_world/vitis/system_wrapper_nwe.xsa}
bsp reload
domain active {zynq_fsbl}
bsp reload
bsp reload
platform generate
platform active {system_wrapper}
platform config -updatehw {C:/Users/Administrator/Desktop/1_hello_world/system_wrapper02.xsa}
platform clean
platform generate
platform generate -domains 
platform active {system_wrapper}
platform config -updatehw {C:/Users/Administrator/Desktop/1_hello_world/system_wrapper04.xsa}
platform generate -domains 
platform clean
platform active {system_wrapper}
platform config -updatehw {C:/Users/Administrator/Desktop/1_hello_world/system_wrapper05.xsa}
platform generate
platform clean
platform generate
platform generate -domains standalone_ps7_cortexa9_0 
platform generate -domains standalone_ps7_cortexa9_0 
platform active {system_wrapper}
platform config -updatehw {C:/Users/Administrator/Desktop/1_hello_world/system_wrapper06.xsa}
platform generate -domains standalone_ps7_cortexa9_0 
platform clean
platform generate
platform active {system_wrapper}
platform generate -domains 
