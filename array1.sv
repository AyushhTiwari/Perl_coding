///////Drawback of Dynamic Array is memory allocation in mandatory//////////


///////////////2d array instantiate nhi kr skte hai///////////
`timescale 1ns / 1ps

module arrray2d();
 // int dyn[][];//[3];//yaha pr coloums fix kr diye hai toh fir 
  //apan dynamically nhi bana skte hai

//int dyn [3][];

initial 
begin
//int dyn[][3];
//  dyn = new[4];// Dynamic rows
//***
//***
//***
//***
///Proper matrix
///////////////////////////////////////////
//int dyn [3][];
//  dyn[0] = new[3];//Dynamic coloumns
//dyn[0] = new[3];
//dyn[1] = new[4];
//dyn[2] = new5];
//***
//****
//*****
//Not proper matrix


////////////Dynamic array initialization/////////////////////
//foreach(dyn[i])
//dyn[i] = new[3];

////////////////////Display of the elements///////////////
//$display("The size of dynamic array is %d",dyn.size);
  
//  dyn[0][0] = 1;
//  $display("Dynamic array is %p",dyn);

end
endmodule



///////////////////////////////// Queues////////////////////////////////////
/////No need to declare memory during run & compile
//<Data type> <var_name>[$]
///Int queue[$] ///no memory allocated
//module example;
//  int queue[$];
//  int m;
//  initial begin
//    $display("The size of the queue is %0d",queue.size);
//    queue = '{1,2};
//    $display("The size of the queue is %0d",queue.size);
    
//    $display("The vale of the queue is %p",queue);
//    queue.push_front(3);
    
//    queue.push_back(5);
   
//    queue.insert(3,4);
    
//    foreach(queue[i])
//      $display("Queue[i]",queue[i]);
    
//     m = queue.pop_front();
//    $display("The value of m is %0d",m);
    
//    queue.pop_back();
    
//     foreach(queue[i])
//      $display("Queue[i]",queue[i]);
    
//    queue.delete();
    
//  end
  
//endmodule

//////////////////////////Associative arrays///////////////////////////////
// <DataType><Array_name>[*]
// initial begin
//   assoss_array[1] = 2;
//   assoss_array[10] = 3;
  // Unpacked,packed , Dynamic array, queue,associative
//module example ;
//  int assoss_array[string];
  
//  initial begin
//    assoss_array["first"] = 1;
//    $display("The value of assos_array is %p",assoss_array);
    
//  end
//endmodule



//////////////////////////////num fuction writing //////////////////////////////////
//exits
//first // last//prev//next()

//////////In verilog we don't have output arguments in function

//module add;
//  int result;
  
//  function int add_num(int a , int b ,output int c);
//    c = a + b;
//  endfunction
  
//  function void display();
//    $display("Hello world");
//  endfunction
  
//  initial begin
//    add_num(1,3,result);
//    $display("The value of result is %0d",result);
    
//    display();
    
//  end
//endmodule

// Code your testbench here
// or browse Examples
module tb;
  int fruits_10 [string];//associative array
  initial begin
    fruits_10 = '{"Apple" : 4,
               "Orange" : 10,
               "Plum" : 9,
               "Guava" : 1};
    
    //size() : Print the number of items in the given dynamic array
    $display("fruits_10.size() = %0d",fruits_10.size());
    
    //num() : Another function to print number of items in given array
    $display("fruits_10.num() = %0d",fruits_10.num());
    
    //exists() : check if a particular key exists in this dynamic array
    if(fruits_10.exists("Orange"))
      $display("Found at %0d ",fruits_10["Orange"]);
    
    if(fruits_10.exists("Apricot"))
      $display("Appricot is avalable");
    else
      $display("Season for apricot is gone.....");
    
    begin
      string f;
      //This function returns true if it succeded and first key is stored
      //In the provided string "f"
      if(fruits_10.first(f))///First present hoga toh wo usko f mai store kr dega
        $display("fruits_10.first [%s] = [%0d]",f,fruits_10[f]);
    end
    
    //last() : Get the last element in the array
    begin
      string f;
      if(fruits_10.last(f))///last present hoga toh wo usko f mai store kr dega
        $display("Fruits_10.last [%s] = %0d",f,fruits_10[f]);
    end
    //prev() : Get the previous element in the array
    begin
      string f = "Orange";
      if(fruits_10.prev(f))
        $display("Fruits_10.prev [%s] = %0d",f,fruits_10[f]);
    end
    
    //next() : Get the next element in the array
    begin
      string f = "Orange";
      if(fruits_10.next(f))
        $display("Fruits_10.next [%s] = %0d",f,fruits_10[f]);
    end
    
    
  end
endmodule



