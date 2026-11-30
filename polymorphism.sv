// // Code your testbench here
// // or browse Examples

// module test;
//   class c1;
    
//     static int a;
//     int b;
//     static function void incr();
//       a++;
//       $display("The value of a is %0d",a);
      
//     endfunction
//     function static void incr2();
//       b++;
//       $display("The value of b is %0d",b);
//     endfunction
    
//   endclass
//   initial 
//     begin
//       c1 c1_h1,c1_h2;
      
//       c1_h1 = new();
      
//       c1_h2 = new();
      
//       c1_h1.incr();
//       c1_h2.incr();
      
//       c1_h1.incr2();
//       c1_h2.incr2();
//     end
// endmodule

module tb;
  class parent;
    virtual task display();
      
      $display("Calling from Parent");
      
    endtask
    
  endclass
  
  class child extends parent;
    task display();
      
      $display("Calling from Child");
      
    endtask
    
  endclass
  initial begin
    parent p1_h;
    child c1_h;
    p1_h = new();
    c1_h = new();
    p1_h.display();
    c1_h.display();
    
    p1_h = c1_h; 
    
    p1_h.display();
    
  end 
  
endmodule























