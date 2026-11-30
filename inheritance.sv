// Code your testbench here
// or browse Examples
module tb;
class parent_class;
  
  int d;
  int m;
  
  function void display();
    $display("displaying from parent class");
  endfunction
  
endclass

class child_class extends parent_class;
  int d_child;
  int m_child;
  
  function void display();
    $display("displaying from child class");
    $display("displaying from child class: d is %0d",d);
    $display("displaying from child class: m is %0d",m);
    $display("displaying from child class: d is %0d",d_child);
    $display("displaying from child class: m is %0d",m_child);
    
  endfunction
  
endclass
  initial begin
     parent_class a_p;
     child_class c_p;
    
//     a_p = new();
//     a_p.d = 10;
//     a_p.m = 20;  
//     a_p.display();
     
    c_p = new();
    c_p.d = 100;
    c_p.m = 200;
    
    c_p.d_child = 1000;
    c_p.m_child = 2000;
    k 
    c_p.display();
    
  end
  
endmodule

