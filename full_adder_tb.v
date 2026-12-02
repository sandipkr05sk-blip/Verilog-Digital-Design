//Test bench for full adder.
module test;
  
  //input as reg type and output as wire type.
  reg a,b,c;
  wire sum,cout;
  
  //instantiation of dut
  full_adder dut(a,b,c,sum,cout);
  
  //Stimuli Geanerate
 
  initial
    begin
       a=0;b=0;c=0;
      #2;
       a=0;b=0;c=1;
      #2;
       a=0;b=1;c=0;
      #2;
       a=0;b=1;c=1;
      #2;
       a=1;b=0;c=0;
      #2;
       a=1;b=0;c=1;
      #2;
       a=1;b=1;c=0;
      #2;
       a=1;b=1;c=1;
      #2;
    end
  // capture the input and output.
  initial
    begin
      $monitor("a=%b,b=%b,c=%b,sum=%b,cout=%b",a,b,c,sum,cout);
    end
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars(0,a,b,c,sum,cout);
    end
endmodule