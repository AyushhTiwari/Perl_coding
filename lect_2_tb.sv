//`timescale 1ns / 1ps


//module person_processor(
//  input struct{
//  int id;
//  string name;
//   struct{
//   int street_no;
//   string city;
//   }addr;
//  }in_person,
//   output struct{
//   int id;
//   string name;
//   struct{
//   int street_no;
//   string city;
//   }addr;
//   }out_person
//    );
    
    
//    always@(*)
//    begin
//    out_person.id=in_person.id;
//    out_person.name = in_person.name;
    
//    //Modify the address
//    out_person.addr.street_no = in_person.addr.street_no + 10;
//    out_person.addr.city = in_person.addr.city;
    
//    end
//endmodule
module example();
struct {
int a,b;
}p1,p2;

initial begin
p1.a = 10;
$display("The value of p2.a is :",p2.a);
end

endmodule
