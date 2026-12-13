# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\SOC_Class\spi_Vitis\spi_platform_rc\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\SOC_Class\spi_Vitis\spi_platform_rc\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {spi_platform_rc}\
-hw {C:\SOC_Class\spi_sensor_soc_integration_rc\spi_sensor_soc_bd_rc_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/SOC_Class/spi_Vitis}

platform write
platform generate -domains 
platform active {spi_platform_rc}
platform generate
