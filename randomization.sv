// // Code your testbench here
// // or browse Examples
// module tb;
  
//   virtual class c1;
//     int a;
//     int b;
    
//     // pure virtual function ko override krna padta hai
// // and pure virtual function ki body nhi hoti hai
//     pure virtual function void display();
// //       $display("I am getting displayed from class");
// //     endfunction
//   endclass
  
//   class c2 extends c1;
// //     function new();
// //       super.display();
// //     endfunction
//     function void display();
//       $display("Displaying from Child");
//     endfunction
//   endclass
  
//   initial begin
//     c1 c1_h;
//     c2 c2_h;
// //     c1_h = new();
//     c2_h = new();
//     //parametrized models in verilog soo parametrized classes
    
    
//   end
  
// // endmodule

//parameterized is basically we can change the values from outside without changing the code
   
// module tb();
//   class packet #(parameter int width = 8);
    
//     bit [width-1:0] data;//bit [7:0] data;
//     function void display();
//       $display("The value of width = %0d,data is %d",width,data);
      
//     endfunction
//   endclass
  
//   initial 
//     begin
//     packet #(16) p1;
    
//     p1 = new();
    
//     p1.data = 16'ha5bd;
//     p1.display();
    
//   end
// endmodule

// typed parameter
module tb();
  class packet #(type t = int);
    t data;// data here is in int data type
    
//     bit [width-1:0] data;//bit [7:0] data;
    function void display();
      $display("data = %p",data);
      
    endfunction
  endclass
  
  initial 
    begin
      packet #(int) p1;
      packet#(string) p2; //handler
      
      p1 = new();
      p2 = new();
      
      p1.data = 10;
      p2.data = "VLSI";
      
      p1.display();
      p2.display();
      
    
  end
endmodule
///See why this code is named as randomization