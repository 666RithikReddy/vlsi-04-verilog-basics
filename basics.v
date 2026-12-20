`timescale 1ns/1ns
module or_gate(input a, b, output y);
  assign y = a | b;
endmodule

module tb;
  reg a, b;
  integer total;
  time stamp;
  wire both, either;
  assign both = a & b;
  or_gate gate1(a,b,either);
  initial begin
    a = 1; b = 0;
    $display("a=%b b=%b", a,b);
    total = 17 + 25;
    $display("sum=%0d", total);
    #1;
    $display("AND=%b OR=%b", both,either);
    stamp = $time;
    $display("reg=%b integer=%0d time=%0d ns",a,total,stamp);
    b = 1; #1;
    $display("a=%b b=%b AND=%b OR=%b",a,b,both,either);
  end
endmodule
