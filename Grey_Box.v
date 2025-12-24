`timescale 1ns / 1ps

module Grey_Box(G_next,G_present,G_previous,P_present);


input G_present,G_previous,P_present;
output G_next;

assign G_next = G_present | (G_previous & P_present);

endmodule