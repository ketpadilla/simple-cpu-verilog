// src/button_onepulse.v
//
// Button One-Pulse Module
//
// Function:
//   Converts a physical pushbutton input into a one-clock-cycle pulse.
//
// Purpose:
//   Prevents one physical button press from being interpreted as multiple
//   save, load, or execute commands by the CPU.


/**
 * @file button_onepulse.v
 * @brief One-clock pulse generator for FPGA pushbuttons.
 *
 * This module synchronizes a pushbutton input to the system clock and
 * generates a single-clock-cycle pulse on the rising edge of the button.
 *
 * Use this for:
 *  - save
 *  - load
 *  - execute
 */

`timescale 1ns / 1ps

module button_onepulse (
    input  clk,
    input  reset,
    input  button_in,

    output pulse_out
);

    reg button_sync_0;
    reg button_sync_1;
    reg button_previous;

    always @(posedge clk) begin
        if (reset) begin
            button_sync_0   <= 1'b0;
            button_sync_1   <= 1'b0;
            button_previous <= 1'b0;
        end
        else begin
            button_sync_0   <= button_in;
            button_sync_1   <= button_sync_0;
            button_previous <= button_sync_1;
        end
    end

    assign pulse_out = button_sync_1 & ~button_previous;

endmodule