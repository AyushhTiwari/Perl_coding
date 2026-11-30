// Code your testbench here
// or browse Examples
module tb;
  
  semaphore sem;
  
  initial
    begin
      sem = new(2);
    end
  
  initial 
    begin
      $display("trying to get the key from 1st initial block");
      sem.get(1);
      #20
      sem.put(1);
      $display("Key submitted in 1st initial block %t",$time);
      
    end
  
  initial begin
    $display("trying to get the key 2nd initial block");
    #2;
    sem.get(1);
    #22;
    sem.put(1);
    $display("Key submitted in 2nd initial block %t",$time);
  end
endmodule