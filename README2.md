# SPI Sensor System on Chip (SoC) Integration
This project designs a Serial Peripheral Interface (SPI) Master using SystemVerilog Hardware Description Language (HDL) and integrates it into a System on Chip (SoC) on the Zybo Z7-10 FPGA board. The SPI Master is a digital hardware circuit which controls communication to an external peripheral device. It does so with a clock signal, chip select signal, and transmits and receives serial data. The external peripheral device used in this project is a light sensor.  
  
This project has two parts:  
Part 1:** Design and simulate a standalone SPI Master.
Part 2:** Package the SPI Master as an AXI-Lite Intellectual Property (IP) and integrate it with the Zynq Processing system on the FPGA board. Then, run a C program to communicate with the light sensor.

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

1.) `spi_clk_div.sv` Clock divider to assist with generating the SPI clock timing.  
2.) `spi_cs_ctrl.sv` Controls the active-low chip select signal.  
3.) `spi_shift_reg.sv` Shifts the transmitted and received serial data.  
4.) `spi_fsm.sv` Controls the operation order during the SPI transfer process.  
5.) `spi_master.sv` Integrates the modules together to perform the complete SPI transfer.  

## Behavioral Simulations
Below are the simulations performed by the corresponding testbench modules on each source design module above:  

### Testbench `tb_spi_clk_div.sv` Module  
![SPI Clock_Divider Waveform](spi_master_rc/images/SPI_Clock_Divider_Waveform.png)  
The `clk_div` value determines how often the `fall_en` and `rise_en` signals are generated. We can see that the clock divider is set to begin at `2` which causes the counter to begin counting from `0` to `2` repeatedly. Then, the `fall_en` and `rise_en` signals alternate every `60ns`. When the module is disabled, the counter stops and resets to zero. Once the clock divider is changed to zero and the module is again enabled, the timing signals generate more often. This confirms the frequency of the SPI communication becomes adjusted and it generates timing signals that determine the speed of SPI communication.  

### Testbench `tb_spi_cs_ctrl.sv` Module  
![SPI Chip Select Waveform](spi_master_rc/images/SPI_Chip_Select_Waveform.png)  
Signal `cs_n` is an active low signal. When `assert_cs` is asserted, `cs_n` returns high. Both control signals are asserted at the same time near the `300ns` time frame to verify that de-assertion takes priority. This confirms how the module correctly selects and deselects.  

### Testbench `tb_spi_shift_reg.sv` Module  
![SPI Shift Register Waveform](spi_master_rc/images/SPI_Shift_Register_Waveform.png)  
The hexadecimal value `0XA5C3` gets loaded into the transmit shift register. The data is transmitted one bit at a time through the `mosi` signal using the `fall_en` signal. Then, at the same time, incoming data is received through the `miso` signal using the `rise_en` signal. Once all 16 bits have been received, the `latch_rx` signal is asserted and `rx_data` updates to `0xFF00`. This confirms that the shift register correctly handles serial data transmission and reception.  

### Testbench `tb_spi_fsm.sv` Module  
![SPI Finite_State_Machine Waveform](spi_master_rc/images/SPI_Finite_State_Machine_Waveform.png)  
When `spi_en` and `start` are asserted, the Finite State Machine (FSM) begins to transfer and asserts the `busy` signal. The `bit_count` then increases as bits are transferred. Then, a second `START` request is applied during the active transfer, but it doesn't interrupt the current operation. Once all 16 bits are transferred, the `latch_rx`, `deassert_cs`, and `done` signals are then asserted. The `busy` signal is then deasserted. This confirms how the FSM controls the sequence of SPI transfers.  

### Testbench `tb_spi_master.sv` Module  
![SPI Master Waveform](spi_master_rc/images/SPI_Master_Waveform.png)  
Two SPI transfers are processed. The first one transmits `0XA5C3` and receives `0X1940` while the second does the same with `0X3C96` and `0X8001`. The `busy` signal stays high during each transfer, the `cs_n` signal remains low, and the SPI clock is generated. Once the transfer is completed, the `done` signal is asserted and the data received gets updated. A `START` request is applied while the SPI Master is disabled, and no new transfer begins. This confirms that all four supporting modules work together to successfully transmit and receive 16-bit data.  

## Summary  
After running the simulations, it is confirmed that the individual modules function as intended and work together within the SPI Master. The design generates adjustable SPI clock timing, controls the chip select signal, and transmits and receives the 16-bit serial data. This design will be used in Part Two to communicate with the external ambient light sensor through a custom AXI-Lite interface.  
