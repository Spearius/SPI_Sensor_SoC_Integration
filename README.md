# SPI Sensor System on Chip (SoC) Integration
This project designs an Serial Peripheral Interface (SPI) Master using SystemVerilog Hardware Description Language (HDL) and integrates it into a System on Chip(SoC) on the Zybo Z7-10 FPGA board. The SPI Master is a digital hardware circuit which controls communication to an external peripheral device. It does so with a clock signal, chip select signal, and transmits and receives serial data. The external peripheral device used in this project is a light sensor.  
  
This project has two parts:  
Part 1:** Design and simulate a standalone SPI Master.
Part 2:** Package the SPI Master as an AXI-Lite Intellectual Property (IP) and integrate it with the Zynq Processing system on the FPGA board. Then, run a C program to communicate with the light sensor.

## Hardware/ Software Used  
1.)  Zybo Z7-10 FPGA Development Board  
2.)  Digilent PmodALS Ambient Light Sensor  
3.)  Vivado 2023.1  
      - SystemVerilog HDL
4.)  Vitis 2023.1  
      - C Programming Language  

# Part One  
First, we created the SPI Master design with five modules:  
1.) `spi_clk_div.sv` Clock divider to assist with generating the SPI clock timing.  
2.) `spi_cs_ctrl.sv` Controls the active-low chip select signal.  
3.) `spi_shift_reg.sv` Shifts the transmitted and received serial data.  
4.) `spi_fsm.sv` Controls the operation order during the SPI transfer process.  
5.) `spi_master.sv` Integrates the modules together to perform the complete SPI transfer.  

### Behavioral Simulations
Below are the simulations performed by the corresponding testbench modules:  

`tb_spi_clk_div.sv`  
[Clock Divider](spi_master_rc/images/SPI_Clock_Divider_Waveform.png)  

