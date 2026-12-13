# SPI Sensor System on Chip (SoC) Integration
This project designs a Serial Peripheral Interface (SPI) Master using SystemVerilog Hardware Description Language (HDL) and integrates it into a System on Chip (SoC) on the Zybo Z7-10 FPGA board. The SPI Master is a digital hardware circuit which controls communication to an external peripheral device. It does so with a clock signal, chip select signal, and transmits and receives serial data. The external peripheral device used in this project is a light sensor.  
  
This project has two parts:  
Part 1: Design and simulate a standalone SPI Master.  
Part 2: Package the SPI Master as an AXI-Lite Intellectual Property (IP) and integrate it with the Zynq Processing system on the FPGA board. Then, run a C program to communicate with the light sensor.

## Hardware/ Software Used  
1.)  Zybo Z7-10 FPGA Development Board  
2.)  Digilent Pmod Ambient Light Sensor (ALS)  
3.)  Vivado 2023.1  
      - SystemVerilog HDL  
4.)  Vitis 2023.1  
      - C Programming Language  

# Part Two  
Using the design from Part One, we packaged it as an Intellectual Property (IP) block and connected it to the Zynq Processing System IP. That way, the ARM processor can configure the SPI registers, start transfers, and read data from the ambient light sensor. Below is the block diagram.  

## System Architecture/ Block Diagram  
![System Block Diagram](spi_sensor_soc_integration_rc/Images/System_Block_Diagram.png)  

The AXI-Lite peripheral uses a 50 MHz system clock and a base address of `0x43C00000`:  
![Address Editor](spi_sensor_soc_integration_rc/Images/Address_Editor.png)  

### Register Mapping

1.)  FPGA_REV - `0x00` FPGA design revision (`0x52000006`)  
2.)  SW_RST - `0x04` Software reset  
3.)  SPI_CTRL - `0x08` SPI enable and start control  
4.)  SPI_STATUS - `0x0C` Busy and transfer completion status  
5.)  SPI_TX - `0x10` 16-bit transmit data  
6.)  SPI_RX - `0x14` 16-bit received data  
7.)  SPI_CLK_DIV - `0x18` SPI clock divider configuration  

## Behavioral Simulations  

Behavioral simulation `tb_spi_controller_v1_0.sv` was ran to verify SPI Controller operation before testing the physical hardware. Below is the full waveform as well as the nine test cases that passed:  

### Full Waveform  
![Complete AXI-Lite testbench waveform](spi_sensor_soc_integration_rc/Images/Full_Complete_Testbench_Waveform.png)  

### Individual Simulation Waveforms  
| Tests 1–3 | Tests 3–4 |
| :---: | :---: |
| ![Tests 1–3](spi_sensor_soc_integration_rc/Images/Tests1to3_Waveform.png) | ![Tests 3–4](spi_sensor_soc_integration_rc/Images/Tests3to4_Waveform.png) |
| **Test 1:** The FPGA revision register returns the expected value of `0x52000006`. <br><br> **Test 2:** The clock divider is written with `0x06` and returns the same value when read. <br><br> **Test 3:** The `BUSY` bit is asserted after starting an SPI transfer, confirming that the transfer has begun. | **Test 3:** The SPI transfer begins, the chip select signal goes low, and the SPI clock is generated. <br><br> **Test 4:** Once the transfer is completed, the receive register returns the expected value of `0x1940`, confirming successful data reception. |
| **Tests 4–6** | **Test 7** |
| ![Tests 4–6](spi_sensor_soc_integration_rc/Images/Tests4to6_Waveform.png) | ![Test 7](spi_sensor_soc_integration_rc/Images/Test7_Waveform.png) |
| **Test 4:** The received data matches the expected value of `0x1940`. <br><br> **Test 5:** The `DONE` bit is cleared after reading the status register. <br><br> **Test 6:** The `START` bit automatically clears while the SPI enable bit remains asserted. | A START request is applied while the SPI Controller is disabled. The chip select signal remains high and the status register remains zero. This confirms that an SPI transfer cannot begin while the controller is disabled. |
| **Test 8** | **Test 9** |
| ![Test 8](spi_sensor_soc_integration_rc/Images/Test8_Waveform.png) | ![Test 9](spi_sensor_soc_integration_rc/Images/Test9_Waveform.png) |
| A software reset is performed after completing an SPI transfer. The status and receive registers are cleared while the clock divider, SPI enable bit, and transmit data remain unchanged. The software reset bit also automatically clears. This confirms that the reset operates without affecting the existing configuration. | Data is written to reserved and read-only register bits. The read-only register values remain unchanged, while only the valid writable bits are updated. This confirms that reserved and read-only bits are properly protected. |  

## Vitis Software Application
After verifying functionality through the behavioral simulation, the design was exported to a hardware specification file `spi_sensor_soc_bd_rc.xsa` to use in Vitis. While running the bare metal C code `helloworld.c`, a serial terminal was opened and connected through USB to the FPGA board. The baud rate used was 115200 to control the SPI Controller and display sensor readings.  

### Physical Hardware Testing  
Below is the hardware testing and its output:  

Test Output 1: Application initialization, help menu, and initial register values  
![Terminal output 1](spi_vitis_rc/Images/Output1.png)  

Test Output 2: Disabled transfer timeout, SPI enable, sensor readings, and valid clock divider  
![Terminal output 2](spi_vitis_rc/Images/Output2.png)  

Test Output 3: Invalid clock divider, multiple sensor readings, SPI disable, and register values    
![Terminal output 3](spi_vitis_rc/Images/Output3.png)  

Test Output 4: Software reset and register verification  
![Terminal output 4](spi_vitis_rc/Images/Output4.png)  

After entering all commands through physical hardware testing, it confirmed a disabled SPI Controller causes a transfer timeout, invalid clock dividers are rejected, and a software reset clears the received data while retaining the configured clock divider.  

## Resource Utilization and Timing
The resource utilization report shows that the implemented design uses 426 Slice LUTs, 578 Slice Registers, and 185 Slices. The LUTs are used to implement the digital logic, while the registers are used to store data and maintain the states of the SPI Controller. No Block RAM or DSP resources were required for this design.

The system operates at a clock frequency of 50 MHz, which corresponds to a clock period of 20 ns. The timing summary report shows a Worst Negative Slack (WNS) of 13.068 ns and a Worst Hold Slack (WHS) of 0.035 ns. Since both values are positive and the Total Negative Slack (TNS) and Total Hold Slack (THS) are zero, there are no reported setup or hold timing violations. This confirms that the implemented design meets specified timing constraints at the system clock frequency of 50 MHz.  

## Summary  
In Part One, the SPI Master was designed and verified through behavioral simulation. Then, for Part 2, the SPI Master was integrated into a Zynq SoC as a custom AXI-Lite peripheral. The C code application was developed to control the SPI Controller, read ambient light intensity, and display the results through a serial terminal. The simulation and physical hardware tests demonstrated successful communication with the external ambient light sensor and verified the main functions of the complete system.
