
#include "xparameters.h"    // Hardware configuration parameters
#include "xil_printf.h"     // Serial terminal printing
#include "xil_io.h"         // AXI register read and write functions
#include "xil_types.h"      // Xilinx data types
#include "sleep.h"          // Time delay functions
#include "platform.h"       // Platform initialization
#include <stdio.h>          // Standard input and output functions
#include <stdlib.h>         // String conversion functions
#include <ctype.h>          // Character validation functions

extern char inbyte(void);   // Read character from serial terminal

// Base Address
#define SPI_CTRL_BASE       0x43C00000  // SPI Controller base address

// Register Offsets
#define FPGA_REV_REG        0x00        // FPGA revision register
#define SW_RST_REG          0x04        // Software reset register
#define SPI_CTRL_REG        0x08        // SPI control register
#define SPI_STATUS_REG      0x0C        // SPI status register
#define SPI_TX_REG          0x10        // SPI transmit data register
#define SPI_RX_REG          0x14        // SPI receive data register
#define SPI_CLK_DIV_REG     0x18        // SPI clock divider register

// SPI Control Register Masks
#define SPI_START_MASK      0x01        // Bit 0: Start SPI transfer
#define SPI_EN_MASK         0x02        // Bit 1: Enable SPI Controller

// SPI Status Register Masks
#define SPI_BUSY_MASK       0x01        // Bit 0: SPI transfer in progress
#define SPI_DONE_MASK       0x02        // Bit 1: SPI transfer completed

// Clock Configuration
#define SYS_CLK_FREQ        50000000    // 50 MHz system clock
#define MIN_CLK_DIV         0x06        // Minimum clock divider (6)
#define MAX_CLK_DIV         0x18        // Maximum clock divider (24)
#define DEFAULT_CLK_DIV     0x18        // Default divider for 1 MHz SPI

// Sensor Configuration
#define LIGHT_MASK          0xFF        // Mask for 8-bit light value
#define LIGHT_SHIFT         5           // Light data occupies bits [12:5]
#define NUM_SAMPLES         16          // Number of sensor readings
#define SAMPLE_DELAY        100000      // 100 ms delay in microseconds

// Timeout Configuration
#define SPI_TIMEOUT         1000        // Maximum polling attempts
#define POLL_DELAY          10          // 10 us polling delay

// Read SPI Register
u32 spi_read_reg(u32 offset)
{
    return Xil_In32(SPI_CTRL_BASE + offset);     // Read 32-bit register
}

// Write SPI Register
void spi_write_reg(u32 offset, u32 value)
{
    Xil_Out32(SPI_CTRL_BASE + offset, value);    // Write 32-bit register
}

// Extract Light Intensity
u32 spi_get_light(u32 rx_data)
{
    return (rx_data >> LIGHT_SHIFT) & LIGHT_MASK; // Extract bits [12:5]
}

// Command 2: Enable SPI
void spi_enable(void)
{
    spi_write_reg(SPI_CTRL_REG, SPI_EN_MASK);    // Set SPI enable bit
    xil_printf("SPI Controller enabled.\r\n");
}

// Command 3: Disable SPI
void spi_disable(void)
{
    spi_write_reg(SPI_CTRL_REG, 0x00);           // Clear SPI enable bit
    xil_printf("SPI Controller disabled.\r\n");
}

// Command r: Software Reset
void spi_reset(void)
{
    spi_write_reg(SW_RST_REG, 0x01);             // Assert software reset
    xil_printf("SPI software reset completed.\r\n");
}

// SPI Sensor Transfer
int spi_read_sensor(u32 *rx_data, u32 *light)
{
    u32 ctrl;                                   // SPI control register value
    u32 status;                                 // SPI status register value
    u32 timeout;                                // Polling counter
    u32 done_seen = 0;                          // Transfer completion flag

    status = spi_read_reg(SPI_STATUS_REG);       // Clear previous DONE status

    if (status & SPI_BUSY_MASK)
        {
            xil_printf("Error: SPI Controller is busy.\r\n");
            return 0;
        }

    spi_write_reg(SPI_TX_REG, 0x0000);           // Write transmit data
    ctrl = spi_read_reg(SPI_CTRL_REG) & SPI_EN_MASK; // Preserve enable bit
    spi_write_reg(SPI_CTRL_REG, ctrl | SPI_START_MASK); // Start transfer

    // Poll SPI Status Register
    for (timeout = 0; timeout < SPI_TIMEOUT; timeout++)
        {
            status = spi_read_reg(SPI_STATUS_REG);

            if (status & SPI_DONE_MASK)
                {
                    done_seen = 1;              // Save DONE before it clears
                }

            if (((status & SPI_BUSY_MASK) == 0) && done_seen)
                {
                    *rx_data = spi_read_reg(SPI_RX_REG) & 0xFFFF;
                    *light = spi_get_light(*rx_data);

                    return 1;                   // Successful transfer
                }

            usleep(POLL_DELAY);                 // Wait before polling again
        }

    xil_printf("Error: SPI transfer timeout.\r\n");

    if ((ctrl & SPI_EN_MASK) == 0)
        {
            xil_printf("SPI Controller is disabled.\r\n");
        }

    return 0;                                   // Unsuccessful transfer
}

// Command 1: Single Sensor Reading
void spi_single_read(void)
{
    u32 rx_data;                                // Received 16-bit data
    u32 light;                                  // Extracted 8-bit light value

    xil_printf("\r\n--- Single SPI Sensor Reading ---\r\n");

    if (spi_read_sensor(&rx_data, &light))
        {
            xil_printf("Received Data: 0x%04X\r\n", rx_data);
            xil_printf("Light Level: %d / 255\r\n", light);
            xil_printf("SPI transfer completed successfully.\r\n");
        }
}

// Command 4: Read All Registers
void spi_read_registers(void)
{
    u32 revision;                               // FPGA revision
    u32 reset;                                  // Software reset
    u32 ctrl;                                   // SPI control
    u32 status;                                 // SPI status
    u32 tx_data;                                // Transmit data
    u32 rx_data;                                // Receive data
    u32 clk_div;                                // Clock divider
    u32 light;                                  // Light intensity

    revision = spi_read_reg(FPGA_REV_REG);       // Read FPGA revision
    reset = spi_read_reg(SW_RST_REG);            // Read software reset
    ctrl = spi_read_reg(SPI_CTRL_REG);           // Read SPI control
    status = spi_read_reg(SPI_STATUS_REG);       // Read status and clear DONE
    tx_data = spi_read_reg(SPI_TX_REG);          // Read transmit data
    rx_data = spi_read_reg(SPI_RX_REG);          // Read receive data
    clk_div = spi_read_reg(SPI_CLK_DIV_REG);     // Read clock divider

    light = spi_get_light(rx_data);              // Extract 8-bit light value

    xil_printf("\r\n--- SPI Register Values ---\r\n");
    xil_printf("FPGA_REV    [0x00]: 0x%08X\r\n", revision);
    xil_printf("SW_RST      [0x04]: 0x%08X\r\n", reset);
    xil_printf("SPI_CTRL    [0x08]: 0x%08X\r\n", ctrl);
    xil_printf("SPI_STATUS  [0x0C]: 0x%08X\r\n", status);
    xil_printf("SPI_TX      [0x10]: 0x%08X\r\n", tx_data);
    xil_printf("SPI_RX      [0x14]: 0x%08X\r\n", rx_data);
    xil_printf("SPI_CLK_DIV [0x18]: 0x%08X\r\n", clk_div);

    xil_printf("\r\nCurrent Light Level: %d / 255\r\n", light);
}

// Command 5: Change Clock Divider
void spi_set_clk_div(void)
{
    char input[16];                             // User input buffer
    char key;                                   // Keyboard character
    char *end;                                  // End of converted string
    unsigned long clk_div;                      // New clock divider
    u32 readback;                               // Register readback value
    u32 sclk_freq;                              // Calculated SPI frequency
    int index = 0;                              // Input character index
    int too_long = 0;                           // Input length error flag

    xil_printf("\r\n--- SPI Clock Divider Configuration ---\r\n");
    xil_printf("Valid range: 0x06 to 0x18\r\n");
    xil_printf("Enter new hexadecimal divider: ");

    // Read Hexadecimal Input
    while (1)
        {
            key = inbyte();                     // Read keyboard character

            if (key == '\r' || key == '\n')
                {
                    if (index == 0 && !too_long)
                        {
                            continue;           // Ignore leftover newline
                        }

                    break;                      // Finish input
                }

            if (index < (int)sizeof(input) - 1)
                {
                    input[index++] = key;       // Store input character
                    xil_printf("%c", key);       // Display entered character
                }

            else
                {
                    too_long = 1;               // Input exceeds buffer size
                }
        }

    input[index] = '\0';                        // Terminate input string
    xil_printf("\r\n");

    clk_div = strtoul(input, &end, 16);          // Convert hexadecimal input

    // Validate Hexadecimal Input
    if (too_long || !isxdigit((unsigned char)input[0]) ||
        end == input || *end != '\0')
        {
            xil_printf("Error: Invalid hexadecimal input.\r\n");
            return;
        }

    // Validate Clock Divider Range
    if (clk_div < MIN_CLK_DIV || clk_div > MAX_CLK_DIV)
        {
            xil_printf("Error: Clock divider is outside valid range.\r\n");
            xil_printf("Enter a value from 0x06 to 0x18.\r\n");
            return;
        }

    spi_write_reg(SPI_CLK_DIV_REG, (u32)clk_div); // Write new clock divider
    readback = spi_read_reg(SPI_CLK_DIV_REG);    // Read clock divider back

    // Verify Register Write
    if (readback != clk_div)
        {
            xil_printf("Error: Clock divider write verification failed.\r\n");
            return;
        }

    sclk_freq = SYS_CLK_FREQ / (2 * (readback + 1)); // Calculate SCLK frequency

    xil_printf("Clock divider updated successfully.\r\n");
    xil_printf("New CLK_DIV: 0x%02X\r\n", readback);
    xil_printf("Decimal: %d\r\n", readback);
    xil_printf("SCLK: %d Hz\r\n", sclk_freq);
}

// Command 6: Multiple Sensor Readings
void spi_multiple_reads(void)
{
    u32 rx_data;                                // Received 16-bit data
    u32 light;                                  // Extracted 8-bit light value
    u32 minimum = 255;                          // Minimum light reading
    u32 maximum = 0;                            // Maximum light reading
    u32 sum = 0;                                // Sum of all readings
    u32 average;                                // Average light reading
    u32 average_fraction;                       // Decimal portion of average
    int i;                                      // Sample counter

    xil_printf("\r\n--- 16 Consecutive Sensor Readings ---\r\n");

    for (i = 0; i < NUM_SAMPLES; i++)
        {
            if (!spi_read_sensor(&rx_data, &light))
                {
                    xil_printf("Sensor sampling stopped.\r\n");
                    return;
                }

            xil_printf("Sample %02d: RX = 0x%04X, Light = %d\r\n",
                       i + 1, rx_data, light);

            if (light < minimum)
                {
                    minimum = light;            // Update minimum reading
                }

            if (light > maximum)
                {
                    maximum = light;            // Update maximum reading
                }

            sum += light;                       // Add current reading to sum

            if (i < NUM_SAMPLES - 1)
                {
                    usleep(SAMPLE_DELAY);        // Wait 100 ms between readings
                }
        }

    average = sum / NUM_SAMPLES;                // Calculate average
    average_fraction = ((sum % NUM_SAMPLES) * 100) / NUM_SAMPLES;

    xil_printf("\r\n--- Sampling Results ---\r\n");
    xil_printf("Total Samples: %d\r\n", NUM_SAMPLES);
    xil_printf("Minimum: %d\r\n", minimum);
    xil_printf("Average: %d.%02d\r\n", average, average_fraction);
    xil_printf("Maximum: %d\r\n", maximum);
}

// Command h: Display Menu
void print_menu(void)
{
    xil_printf("\r\n***\r\n");
    xil_printf("       SPI Sensor SoC Integration\r\n");
    xil_printf("             Cuestas, Roberto\r\n");
    xil_printf("***\r\n");
    xil_printf("1 - Perform single sensor reading\r\n");
    xil_printf("2 - Enable SPI Controller\r\n");
    xil_printf("3 - Disable SPI Controller\r\n");
    xil_printf("4 - Read all SPI registers\r\n");
    xil_printf("5 - Change SPI clock divider\r\n");
    xil_printf("6 - Perform 16 sensor readings\r\n");
    xil_printf("r - Perform software reset\r\n");
    xil_printf("h - Display help menu\r\n");
    xil_printf("***\r\n");
}

// Main Application
int main(void)
{
    char command;                               // User menu command

    init_platform();                            // Initialize platform

    // Initialize SPI Controller
    spi_write_reg(SW_RST_REG, 0x01);             // Reset SPI logic
    spi_write_reg(SPI_CTRL_REG, 0x00);           // Disable SPI Controller
    spi_write_reg(SPI_TX_REG, 0x0000);           // Clear transmit data
    spi_write_reg(SPI_CLK_DIV_REG, DEFAULT_CLK_DIV); // Set 1 MHz SPI clock

    xil_printf("\r\nSPI Sensor Application Initialized.\r\n");
    xil_printf("FPGA Revision: 0x%08X\r\n", spi_read_reg(FPGA_REV_REG));
    xil_printf("System Clock: 50 MHz\r\n");
    xil_printf("SPI Clock: 1 MHz\r\n");
    xil_printf("SPI Controller initially disabled.\r\n");

    print_menu();                               // Display help menu

    while (1)
        {
            xil_printf("\r\nEnter command: ");

            do
                {
                    command = inbyte();         // Read keyboard command
                }
            while (command == '\r' || command == '\n');

            xil_printf("%c\r\n", command);

            switch (command)
                {
                    case '1':
                        spi_single_read();      // Single sensor reading
                        break;

                    case '2':
                        spi_enable();           // Enable SPI Controller
                        break;

                    case '3':
                        spi_disable();          // Disable SPI Controller
                        break;

                    case '4':
                        spi_read_registers();   // Display all registers
                        break;

                    case '5':
                        spi_set_clk_div();      // Change clock divider
                        break;

                    case '6':
                        spi_multiple_reads();   // Perform 16 sensor readings
                        break;

                    case 'r':
                    case 'R':
                        spi_reset();            // Perform software reset
                        break;

                    case 'h':
                    case 'H':
                        print_menu();           // Display help menu
                        break;

                    default:
                        xil_printf("Invalid command. Press h for help.\r\n");
                        break;
                }
        }

    return 0;
}
