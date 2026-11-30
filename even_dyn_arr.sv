module tb;
  class test;
    rand int arr [];
    constraint arr_size{
      arr.size()==10;
    }
    
    constraint arr_data{
      foreach(arr[i])
        arr[i]%2==0;
    }
  endclass
  initial begin
    test t1;
    t1 = new();
    if(t1.randomize())
      begin
        foreach(t1.arr[i])
          $display("The value of arr[%0d] is %0d",i,t1.arr[i]);
      end
    else
      $display("Randomization failed");
    
  end
  
endmodule