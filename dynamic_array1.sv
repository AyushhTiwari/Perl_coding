`timescale 1ns / 1ps

//Packed array we can't increase size or array in runtime

//module array1();
//int arr[2][2][2];

//initial begin
//arr = '{
//          '{'{default : 1},'{default:0}},
//          '{'{default : 0},'{default:0}}
//          };
//          $display("The value of arr is %p",arr);
//end
//endmodule

/////////////////////////////////////////////////////////////////////////////////
//module example();
//int dyn[];//Dynamic array initialization  //use bit here

//initial begin
//dyn = new[5];//5 no of location is created of 1 bit storage 
////////////////////How to store data in this 
/////4 method
////array aggregrate method
////for loop
////foreach
/////indexing method

//dyn = '{1,2,3,4,5};
////dyn = new[8];//// if we do this all previous elements got deleted 
////and all 0 will be there
//dyn = new[8](dyn);

//$display("The value of dyn is %p",dyn);

//$display("The size of my dynamic array is %d",dyn.size());

//dyn.delete();

//end

//endmodule

//////////////////////////////////////////////////////////////////////////
module example();
int dyn1[];//Dynamic array initialization 
int dyn2[];

initial begin
dyn1 = new[3];
dyn1 = '{1,2,3};

dyn2 = dyn1;
$display("The value of dyn is %p",dyn2);
$display("The size of my dynamic array is %d",dyn2.size());

dyn2 = '{2,3,4};

$display("The value of dyn is %p",dyn1);
$display("The size of my dynamic array is %d",dyn1.size());

$display("The value of dyn is %p",dyn2);
$display("The size of my dynamic array is %d",dyn2.size());

end

endmodule



