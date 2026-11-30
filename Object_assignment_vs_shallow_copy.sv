module tb;
class c1;
  int a;
  
  function c1 copy();
    copy = new();
    copy.a = this.a;
  endfunction
  
  function void display(string s);
    $display("%s : The value of a is %0d",s,a);
  endfunction
  
endclass

class c2;
  int b;
  c1 c12;
  function new();
    c12 = new();
  endfunction
 
  function void display(string s);
    $display("%s : the value of b  is %0d",s,b);
  endfunction
  
  function c2 copy();
    copy = new();
    copy.b = this.b;
    copy.c12 = this.c12.copy();
  endfunction

  
endclass

  initial begin
    // initialization of the class
    c2 c2_h1,c2_h2;
    c2_h1 = new();
    
    /// changing the variable inside inside class 2
    
    // Experiment --- 1

//     c2_h2 = c2_h1;//Object assignment
      
//     c2_h1.b = 10;
//     c2_h1.display("This is the first handle");
//     c2_h2.display("This is the first handle");
    
//     c2_h2 = new c2_h1;//Shallow copy
    
//     c2_h2.b = 20;
//     c2_h1.display("This is the first handle");
//     c2_h2.display("This is the first handle");
    
    // Experiment --- 2
    
//      c2_h2 = c2_h1;//Object assignment
    
        //Changing variable inside the class
    c2_h2 = c2_h1.copy();//Shallow copy
     c2_h1.c12.a = 10;
      c2_h1.c12.display("This is the Second handle");
      c2_h2.c12.display("This is the Second handle");
      
//      c2_h2 = new c2_h1;//Shallow copy
     
     c2_h2.c12.a = 20;
      c2_h1.c12.display("This is the Second handle");
      c2_h2.c12.display("This is the Second handle");
    
    
  end
endmodule

module test;
//   class c1;
    
//     int a_c1;
//     function void display();
//       $display("From class c1 : a_c1 is %d",a_c1);
//     endfunction
    
//   endclass
  
//   class c2;
//     c1 c1_h = new();
    
//     int a_c2;
//     function void display();
//       $display("from class c2 : a_c2 is %0d",a_c2);
//     endfunction
    
//   endclass
  
//   initial begin
//     c1 c1_h = new();
//     c2 c2_h = new();
//   //  c2_h = c1_h; // can't work
    
//   end
// endmodule
// Code your testbench here
// or browse Examples
module tb;
  class parent;
    int a;
    int b;
    function void display();
      $display("I am inside parent class  and data inside it is %0d and %0d",a,b);
      
    endfunction
  endclass
  
  class child extends parent;
    int c;
    int d;
    function void display();
         $display("I am inside child class  and data inside it is %0d and %0d and %0d and %0d ",a,b,c,d);
      
     endfunction
    
  endclass
  initial begin
    parent p1;
    child c1;
    p1 = new();
    c1 = new();
    p1.a = 10;
    p1.b = 20;
    p1 = c1;
    c1.display();
    
//     c1 = p1;
  end
endmodule