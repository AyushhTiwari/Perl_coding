// Code your testbench here
// or browse Examples

class trans;
  reg [7:0] data;
  reg [3:0] addr;
  
    function void display();
      $display("Inside the class trans");
  endfunction
  
endclass

class c1;
  trans t1;
  mailbox #(trans) mbox_c1;
  
  function new(mailbox #(trans) mbox_c1);
    this.mbox_c1 = mbox_c1;
    t1 = new();
  endfunction
  
  function void display();
    $display("Inside the class c1");
  endfunction
  
  task run_c1;
    
    t1.data = 10;
    t1.addr = 5;
    
    mbox_c1.put(t1);
  endtask
  
endclass

class c2;
  
  trans t2;
  mailbox #(trans) mbox_c2;
  
  task run_c2;
    mbox_c2.get(t2);
    $display("The value of data recieve by class 2from class 1 is %d",t2.data);
  endtask
  
  function new(mailbox #(trans) mbox_c2);
    this.mbox_c2 = mbox_c2;
  endfunction
    
  
    function void display();
      $display("Inside the class c2");
  endfunction
  
endclass

module top;
  
  c1 c1_h;
  c2 c2_h;
  
  trans t1_h;
  mailbox #(trans) mbox_top = new();
  
  initial begin
    c1_h = new(mbox_top);
    c2_h = new(mbox_top);
    
    c1_h.display();
    c2_h.display();
    
    c1_h.run_c1();
    c2_h.run_c2();
    
  end 
  
endmodule

// Code your testbench here
// or browse Examples
module tb;
  
  mailbox mbx;
  int recieved_data;
  int recieved_data2;
  initial 
    begin
      mbx = new();
    end
  initial begin
    mbx.put(5);
    $display("Data sent into mailbox");
    
  end
  
  initial begin
    mbx.get(recieved_data);
    $display("recieved_data is %d",recieved_data);
//     mbx.get(recieved_data);
//     $display("recieved_data for second time %d",recieved_data);
    mbx.try_get(recieved_data2);
    $display("recieved_data for second time %d",recieved_data2);
    
    if(mbx.try_get(recieved_data2))
      $display("data present");
    else
      $display("data is not present");
    
    
  end
endmodule
    
    // // Code your testbench here
// // or browse Examples
// module tb;
  
//   mailbox mbx;
//   int recieved_data;
//   int recieved_data2;
//   initial 
//     begin
//       mbx = new();
//     end
//   initial begin
//     mbx.put(5);
//     $display("Data sent into mailbox");
    
//   end
  
//   initial begin
//     mbx.get(recieved_data);
//     $display("recieved_data is %d",recieved_data);
// //     mbx.get(recieved_data);
// //     $display("recieved_data for second time %d",recieved_data);
//     mbx.try_get(recieved_data2);
//     $display("recieved_data for second time %d",recieved_data2);
    
//     if(mbx.try_get(recieved_data2))
//       $display("data present");
//     else
//       $display("data is not present");
    
    
//   end
// endmodule

// Code your testbench here
// or browse Examples
module tb;
  
  mailbox mbx;
  int recieved_data;
  int recieved_data2;
  initial 
    begin
      mbx = new();
    end
  initial begin
    mbx.put(5);
    $display("Data sent into mailbox");
    
  end
  
  initial begin
    mbx.peek(recieved_data);
    $display("recieved_data is %d",recieved_data);

    
    if(mbx.try_get(recieved_data2))
      begin
        $display("data present");
        $display("recieved_data is %d",recieved_data2);
      end
    
    else
      $display("data is not present");
    
    
  end
endmodule