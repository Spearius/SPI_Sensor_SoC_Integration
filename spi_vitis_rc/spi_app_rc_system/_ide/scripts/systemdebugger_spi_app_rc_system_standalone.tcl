# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\SOC_Class\spi_Vitis\spi_app_rc_system\_ide\scripts\systemdebugger_spi_app_rc_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\SOC_Class\spi_Vitis\spi_app_rc_system\_ide\scripts\systemdebugger_spi_app_rc_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351BE7AA3A" && level==0 && jtag_device_ctx=="jsn-Zybo Z7-210351BE7AA3A-13722093-0"}
fpga -file C:/SOC_Class/spi_Vitis/spi_app_rc/_ide/bitstream/spi_sensor_soc_bd_rc_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/SOC_Class/spi_Vitis/spi_platform_rc/export/spi_platform_rc/hw/spi_sensor_soc_bd_rc_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/SOC_Class/spi_Vitis/spi_app_rc/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/SOC_Class/spi_Vitis/spi_app_rc/Debug/spi_app_rc.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
