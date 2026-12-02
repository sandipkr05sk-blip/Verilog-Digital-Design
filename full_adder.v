// Full_Adder_By_Using_Gate_Level_Modelling.

module full_adder(a,b,c,sum,cout);
  
  input a,b,c;
  output sum,cout;
  
  wire w1,w2,w3;
  
  xor x1(sum,a,b,c);
  and a1(w1,a,b);
  and a2(w2,b,c);
  and a3(w3,a,c);
  or o1(cout,w1,w2,w3);
  
endmodule