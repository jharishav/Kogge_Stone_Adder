`timescale 1ns / 1ps

module Blue_Box (P_next,G_next,P_present,P_previous,G_present,G_previous);

input P_present,P_previous,G_present,G_previous;
output P_next, G_next;

assign P_next = P_present & P_previous;
assign G_next = G_present | (G_previous & P_present);

endmodule