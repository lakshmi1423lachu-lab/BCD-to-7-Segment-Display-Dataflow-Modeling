module tb_bcd_to_7segment;

reg  [3:0] BCD;
wire [6:0] seg;

bcd_to_7segment uut (
    .BCD(BCD),
    .seg(seg)
);

initial begin

    $dumpfile("bcd_to_7segment.vcd");
    $dumpvars(0, tb_bcd_to_7segment);

    $monitor("Time=%0t BCD=%b seg=%b", $time, BCD, seg);

    BCD = 4'b0000; #10;
    BCD = 4'b0001; #10;
    BCD = 4'b0010; #10;
    BCD = 4'b0011; #10;
    BCD = 4'b0100; #10;
    BCD = 4'b0101; #10;
    BCD = 4'b0110; #10;
    BCD = 4'b0111; #10;
    BCD = 4'b1000; #10;
    BCD = 4'b1001; #10;

    $finish;

end

endmodule