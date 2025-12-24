`timescale 1ns / 1ps

module kogge_stone_adder(A,B,Cin,Sum,Carry);

input [7:0] A, B;
input Cin;
output [7:0] Sum;
output Carry;

wire [7:0] Pi, Gi;
wire [7:0] P_first,G_first; // Propagation and Generation bits for 1st stage
wire [6:0] P_second,G_second;  //Propagation and Generation bits for 2nd stage
wire [4:0] P_third,G_third;   //Propagation and Generation bits for 3rd stage

//Pre processing stage

Black_Box black1(.Pi(Pi[0]),.Gi(Gi[0]),.Ai(A[0]),.Bi(B[0]));
Black_Box black2(.Pi(Pi[1]),.Gi(Gi[1]),.Ai(A[1]),.Bi(B[1]));
Black_Box black3(.Pi(Pi[2]),.Gi(Gi[2]),.Ai(A[2]),.Bi(B[2]));
Black_Box black4(.Pi(Pi[3]),.Gi(Gi[3]),.Ai(A[3]),.Bi(B[3]));
Black_Box black5(.Pi(Pi[4]),.Gi(Gi[4]),.Ai(A[4]),.Bi(B[4]));
Black_Box black6(.Pi(Pi[5]),.Gi(Gi[5]),.Ai(A[5]),.Bi(B[5]));
Black_Box black7(.Pi(Pi[6]),.Gi(Gi[6]),.Ai(A[6]),.Bi(B[6]));
Black_Box black8(.Pi(Pi[7]),.Gi(Gi[7]),.Ai(A[7]),.Bi(B[7]));

//Carry-Generation and Propagation Stage

Grey_Box grey1(.G_next(G_first[0]),.G_present(Gi[0]),.G_previous(Cin),.P_present(Pi[0]));
Blue_Box blue2(.P_next(P_first[1]),.G_next(G_first[1]),.P_present(Pi[1]),.P_previous(Pi[0]),.G_present(Gi[1]),.G_previous(Gi[0]));
Blue_Box blue3(.P_next(P_first[2]),.G_next(G_first[2]),.P_present(Pi[2]),.P_previous(Pi[1]),.G_present(Gi[2]),.G_previous(Gi[1]));
Blue_Box blue4(.P_next(P_first[3]),.G_next(G_first[3]),.P_present(Pi[3]),.P_previous(Pi[2]),.G_present(Gi[3]),.G_previous(Gi[2]));
Blue_Box blue5(.P_next(P_first[4]),.G_next(G_first[4]),.P_present(Pi[4]),.P_previous(Pi[3]),.G_present(Gi[4]),.G_previous(Gi[3]));
Blue_Box blue6(.P_next(P_first[5]),.G_next(G_first[5]),.P_present(Pi[5]),.P_previous(Pi[4]),.G_present(Gi[5]),.G_previous(Gi[4]));
Blue_Box blue7(.P_next(P_first[6]),.G_next(G_first[6]),.P_present(Pi[6]),.P_previous(Pi[5]),.G_present(Gi[6]),.G_previous(Gi[5]));
Blue_Box blue8(.P_next(P_first[7]),.G_next(G_first[7]),.P_present(Pi[7]),.P_previous(Pi[6]),.G_present(Gi[7]),.G_previous(Gi[6]));

//Carry-Generation and Propagation Second Stage

Grey_Box grey2(.G_next(G_second[0]),.G_present(G_first[1]),.G_previous(Cin),.P_present(P_first[1]));
Grey_Box grey3(.G_next(G_second[1]),.G_present(G_first[2]),.G_previous(G_first[0]),.P_present(P_first[2]));
Blue_Box blue9(.P_next(P_second[2]),.G_next(G_second[2]),.P_present(P_first[3]),.P_previous(P_first[1]),.G_present(G_first[3]),.G_previous(G_first[1]));
Blue_Box blue10(.P_next(P_second[3]),.G_next(G_second[3]),.P_present(P_first[4]),.P_previous(P_first[2]),.G_present(G_first[4]),.G_previous(G_first[2]));
Blue_Box blue11(.P_next(P_second[4]),.G_next(G_second[4]),.P_present(P_first[5]),.P_previous(P_first[3]),.G_present(G_first[5]),.G_previous(G_first[3]));
Blue_Box blue12(.P_next(P_second[5]),.G_next(G_second[5]),.P_present(P_first[6]),.P_previous(P_first[4]),.G_present(G_first[6]),.G_previous(G_first[4]));
Blue_Box blue13(.P_next(P_second[6]),.G_next(G_second[6]),.P_present(P_first[7]),.P_previous(P_first[5]),.G_present(G_first[7]),.G_previous(G_first[5]));

//Carry-Generation and Propagation Third Stage

Grey_Box grey4(.G_next(G_third[0]),.G_present(G_second[2]),.G_previous(Cin),.P_present(P_second[2]));
Grey_Box grey5(.G_next(G_third[1]),.G_present(G_second[3]),.G_previous(G_first[0]),.P_present(P_second[3]));
Grey_Box grey6(.G_next(G_third[2]),.G_present(G_second[4]),.G_previous(G_second[0]),.P_present(P_second[4]));
Grey_Box grey7(.G_next(G_third[3]),.G_present(G_second[5]),.G_previous(G_second[1]),.P_present(P_second[5]));
Blue_Box blue14(.P_next(P_third[4]),.G_next(G_third[4]),.P_present(P_second[6]),.P_previous(P_second[2]),.G_present(G_second[6]),.G_previous(G_second[2]));

//Post Processing Stage

White_Box white1(.Si(Sum[0]),.Pi(Pi[0]),.C_previous(Cin));
White_Box white2(.Si(Sum[1]),.Pi(Pi[1]),.C_previous(G_first[0]));
White_Box white3(.Si(Sum[2]),.Pi(Pi[2]),.C_previous(G_second[0]));
White_Box white4(.Si(Sum[3]),.Pi(Pi[3]),.C_previous(G_second[1]));
White_Box white5(.Si(Sum[4]),.Pi(Pi[4]),.C_previous(G_third[0]));
White_Box white6(.Si(Sum[5]),.Pi(Pi[5]),.C_previous(G_third[1]));
White_Box white7(.Si(Sum[6]),.Pi(Pi[6]),.C_previous(G_third[2]));
White_Box white8(.Si(Sum[7]),.Pi(Pi[7]),.C_previous(G_third[3]));
Grey_Box grey8(.G_next(Carry),.G_present(G_third[4]),.G_previous(Cin),.P_present(P_third[4]));

endmodule
