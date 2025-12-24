`timescale 1ns / 1ps

module Black_Box(Pi,Gi,Ai,Bi);

input Ai, Bi;
output Pi,Gi;

xor g1(Pi,Ai,Bi);
and g2(Gi,Ai,Bi);

endmodule