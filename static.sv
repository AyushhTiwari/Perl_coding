// // Code your testbench here
// // or browse Examples
// module tb;
//   class parent;
//     int a;
//     int b;
//     function void display();
//       $display("I am inside parent class  and data inside it is %0d and %0d",a,b);
   
      
//     endfunction
//   endclass
  
//   class child extends parent;
//     int c;
//     int d;
// //     function void display();
// // //          $display("I am inside child class  and data inside it is %0d and %0d and %0d and %0d ",a,b,c,d);
// //      endfunction
    
//       function display();
//         super.display();
//       endfunction
    
//   endclass
//   initial begin
//     parent p1;
//     child c1;
//     p1 = new();
//     c1 = new();
//     p1.a = 10;
//     p1.b = 20;
//     p1 = c1;
//     c1.display();
    
// //     c1 = p1;
//   end
// endmodule


// module test;
  
//   class c1;
    
//     static int a;
//     int b;
    
//     function void incr(string s);
//       a++;
//       b++;
      
//       $display("%s :The value of a is %0d",s,a);
//       $display("%s :The value of b is %0d",s,b);
      
//     endfunction
    
//   endclass
  
//   c1 c1_h1,c1_h2;
//     initial begin
      
//       c1_h1 = new();
//       c1_h2 = new();
//       //case -1 
//       c1_h1.incr("c1_h1");
//       c1_h2.incr("c1_h1");
//     end
// endmodule

module test;
  class c1;
    
    int a;
    static function void incr();
      a++;
      $display("The value of a is %0d",a);
      
    endfunction
    
  endclass
  initial 
    begin
      c1 c1_h1,c1_h2;
      
      c1_h1 = new();
      
      c1_h2 = new();
      
      c1_h1.incr();
      c1_h2.incr();
      
    end
  
      
  
      




















































