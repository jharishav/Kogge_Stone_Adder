`timescale 1ns / 1ps


module White_Box(Si,Pi,C_previous);

input Pi,C_previous;
output Si;

xor x1(Si,Pi,C_previous);

endmodule
