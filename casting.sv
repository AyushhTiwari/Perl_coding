module tb;
  class parent;
    int a;
    
    virtual function void display();
      $display("displaying from parent class");
      
    endfunction
  endclass
  
  class child extends parent;
    function void display();
      $display("displaying from child class");
    endfunction
  endclass
  
  initial begin
    parent p_h;
    
    child c_h1,c_h2;
    
    p_h = new();
    
    c_h1 = new();
    
//     p_h = c_h1;
    
    //     c_h2 = p_h;///? (Concept of casting)
    $cast(c_h2,p_h);
    
    p_h.display();
  end
endmodule