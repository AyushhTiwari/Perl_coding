`timescale 1ns / 1ps


module person_processor(
  input struct{
  int id;
  string name;
   struct{
   int street_no;
   string city;
   }addr;
  }in_person,
   output struct{
   int id;
   string name;
   struct{
   int street_no;
   string city;
   }addr;
   }out_person
    );
    
    
    always@(*)
    begin
    out_person.id=in_person.id;
    out_person.name = in_person.name;
    
    //Modify the address
    out_person.addr.street_no = in_person.street_no + 10;
    
    end
endmodule
