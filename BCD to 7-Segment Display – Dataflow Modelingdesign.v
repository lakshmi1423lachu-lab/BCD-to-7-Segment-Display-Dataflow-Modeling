module bcd_to_7segment (
    input  [3:0] BCD,
    output [6:0] seg
);

    // seg = {a,b,c,d,e,f,g}

    assign seg[6] = (~BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]);

    assign seg[5] = (~BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] & ~BCD[2] &  BCD[1] &  BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]);

    assign seg[4] = (~BCD[3] & ~BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]);

    assign seg[3] = (~BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] &  BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]);

    assign seg[2] = (~BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] & ~BCD[2] &  BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] &  BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] & ~BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    ( BCD[3] & ~BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] & ~BCD[2] &  BCD[1] &  BCD[0]);

    assign seg[1] = (~BCD[3] & ~BCD[2] & ~BCD[1] & ~BCD[0]) |
                    (~BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] & ~BCD[2] &  BCD[1] & ~BCD[0]) |
                    (~BCD[3] & ~BCD[2] &  BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] &  BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] & ~BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]);

    assign seg[0] = (~BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] & ~BCD[2] &  BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] & ~BCD[0]) |
                    ( BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]);

endmodule