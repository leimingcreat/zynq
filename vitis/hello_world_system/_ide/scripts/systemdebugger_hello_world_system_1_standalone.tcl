# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\Users\Administrator\Desktop\1_hello_world\vitis\hello_world_system\_ide\scripts\systemdebugger_hello_world_system_1_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\Users\Administrator\Desktop\1_hello_world\vitis\hello_world_system\_ide\scripts\systemdebugger_hello_world_system_1_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/Users/Administrator/Desktop/1_hello_world/vitis/system_wrapper/export/system_wrapper/hw/system_wrapper_nwe.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/Users/Administrator/Desktop/1_hello_world/vitis/hello_world/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/Users/Administrator/Desktop/1_hello_world/vitis/hello_world/Debug/hello_world.elf
configparams force-mem-access 0
bpadd -addr &main
