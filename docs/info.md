<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This code describes in Verilog a 4-bit combinational Arithmetic Logic Unit (ALU), designed to execute 6 basic operations (2 logical and 4 arithmetic) selected via a 3-bit control signal.


## How to test

To test the ALU, apply two 4-bit binary values to inputs A[3:0] and B[3:0], and select the desired operation using the 3-bit control input CTRL[2:0]:

000: Bitwise AND (A & B)

001: Bitwise OR (A | B)

010: Addition (A + B)

011: Multiplication (A * B)

100: Subtraction (A - B)

101: Integer division (A / B, ensuring B is not 0000)

110 or 111: Default output (0000)

The 4-bit output will update immediately on RESULT[3:0]. (Note: due to the 4-bit output width, results greater than 15 during addition or multiplication will wrap around/truncate to the 4 least significant bits).

## External hardware

None. This is a self-contained combinational logic block; optional switches/buttons for inputs (A, B, CTRL) and LEDs for RESULT can be used for physical board testing.

List external hardware used in your project (e.g. PMOD, LED display, etc), if any
