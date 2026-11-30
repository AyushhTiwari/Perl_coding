`timescale 1ns / 1ps

// ////////////////////////////Structure datatype/////////////////////////////

//module struct_example();
/////Struct Defination

//typedef struct {
//int street_no;
//string city;
//}address_t;

//typedef struct{
//int id;
//string name;
//address_t addr;
//}person_t;

//person_t p1; // variable of type person_t

//initial begin
//p1.id = 20011212;
//p1.name = "Ayush Tiwari";
//p1.addr.street_no = 14;
//p1.addr.city = "Bangalore";

//$display("Id of Person : %d",p1.id);
//$display("Name of Person : %s",p1.name);
//$display("Street No of Person : %d",p1.addr.street_no);
//$display("City of Person : %s",p1.addr.city);

//end

//endmodule

////////////////////////////Introduction TO ENUM//////////////////////////
//module to_enum();
//enum {True, False} e_true_false;

//initial begin
//e_true_false = False;
////e_true_false = 3;
//$display("The value of e_true_false : %d",e_true_false);

//end
//endmodule


//Green = 0, Yellow = 1, RED = 2 , Blue = 3

typedef enum {Green = 3 , Yellow, Red, Blue} colors;//can provide the index
module tb;

initial begin
colors color;
color = Yellow;

$display("color.first() = %0d",color.first());
$display("color.last() = %0d",color.last());
$display("color.next() = %0d",color.next());
$display("color.prev() = %0d",color.prev());
$display("color.num() = %0d",color.num());
$display("color.name() = %s",color.name());
$display("color.name() = %d",color.name());//Returns the index of color
end
endmodule
