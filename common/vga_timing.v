module vga_timing (
    input  wire       clk,
    input  wire       rst,
    output reg  [9:0] hc,
    output reg  [9:0] vc,
    output wire       hs,
    output wire       vs,
    output wire       de,
    output wire       frame
);
    always @(posedge clk) begin
        if (rst) begin
            hc <= 10'd0;
            vc <= 10'd0;
        end else if (hc == 10'd799) begin
            hc <= 10'd0;
            vc <= (vc == 10'd524) ? 10'd0 : vc + 10'd1;
        end else begin
            hc <= hc + 10'd1;
        end
    end

    assign hs    = ~((hc >= 10'd656) && (hc < 10'd752));
    assign vs    = ~((vc >= 10'd490) && (vc < 10'd492));
    assign de    = (hc < 10'd640) && (vc < 10'd480);
    assign frame = (hc == 10'd0) && (vc == 10'd480);
endmodule
