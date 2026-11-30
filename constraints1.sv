// // Code your design here
// module tb;
//   class test;
//     rand int a;
//     constraint a_range{a < 5 ;};
//   endclass
  
//   initial 
//     begin
//     test t_h;
    
//     t_h = new();
    
//     repeat(10) 
//       begin
      
//     t_h.randomize();
    
//       $display("The value of a is %0d",t_h.a);
//       end
    
//     end
// endmodule
// Code your testbench here
// or browse Examples
// module top;
  
//   class test1;
    
//     rand int a;
    
//     constraint range1{ a > 20; };
    
//   endclass
  
//   class test2 extends test1;
    
//     constraint range2{a < 30;};
    
//   endclass
  
//   initial
//     begin
//       test1 t_1;
//       test2 t_2;
      
// //       t_1 = new();
//       t_2 = new();
      
//       repeat(10) begin
      
//       t_2.randomize();
      
//         $display("The value of a is %d",t_2.a);
        
//       end
      
//     end
  
// endmodule

module top;
  int success;
  
  class test1;
    
    rand int a;
    
    constraint range1{ a > 20; };
    
  endclass
  
  class test2 extends test1;
    
    constraint range2{a < 30;};
    
  endclass
  
  initial
    begin
      test1 t_1;
      test2 t_2;
      
      t_1 = new();
      t_2 = new();
      
      repeat(10) begin
        t_2.rand_mode(1);
      
      success = t_2.randomize();
      
        $display("The value of a is %d and sucess = %0d",t_2.a,success);
        
      end
      
    end
  
endmodule

module top;
  
  class test1;
    
    rand int a;
//     constraint c1{ a inside {1,3,5,[50:100]};};
    constraint c1{ a dist{1 := 5, 2 :=10 };};
    
  endclass
  
//   class test2 extends test1;
    
//     constraint c2{ a < 100;};
    
//   endclass
  
  initial begin
    test1 t1;
//     test2 t2;
    
    t1 = new();
//     t2 = new();
    
    repeat(15) begin
      
    
    t1.randomize();
    

    
      $display("t2.a = %d",t1.a);
    end
    
  end 
endmodule




      