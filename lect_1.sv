`timescale 1ns / 1ps

///////////Another Code////////////////////////////////////////////////
//module example;

//endmodule
//module example(input a,b,output  x, output reg y);
//  assign x=0;//can't take reg datatype
//  initial 
//    y = 1;// use reg  
  
//endmodule 

///////////Another Code////////////////////////////////////////////////
//module example;

//logic x , y;// Continous and Procedural block
//assign x = 0;// when x is in both block then it will be don't care
//initial y = 1;
  
//endmodule 

///////////Another Code////////////////////////////////////////////////
//module example;// bit [7:0]a is signed
//// While byte a is unsigned
//bit a;
//byte b;
//byte c;

//initial
//begin
//a =1'bx;
//b = 128;
//c =127;

//$display("The value of a is %b",a);
//$display("The value of b is %b",b);
//$display("The value of b is %d",b);
//$display("The value of c is %d",c);
//$display("The value of c is %b",c);
//end

//endmodule


////////////////////////Lecture - 3////////////////////////////////


///////////Another Code////////////////////////////////////////////////
// Structure in System Verilog
module example;

//struct{int id;
//string name;}person;

//initial begin
////person.id = 1;
////person.name = "Ayush Gandu";
//person = '{1,"Ayush Gandu"};

//$display("The value of person's id is %d",person.id);
//$display("The value of person's name is %s",person.name);

//$display("The Structure person is %p",person);
//end

struct {int m ;
int n;
struct {int a;
int b;}p1;
}p2;

initial begin
p2.p1.a = 1;
p2.p1.b = 2;
p2.m = 10;
p2.n = 1;

$display("The value of person's id is %d",p1.);
$display("The value of person's name is %s",person.name);

end

endmodule

