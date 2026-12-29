module top (
    input  wire       clk27,
    output wire       tmds_clk_p,
    output wire       tmds_clk_n,
    output wire [2:0] tmds_d_p,
    output wire [2:0] tmds_d_n
);
    wire       clk_pix, rst;
    wire [9:0] hc, vc;
    wire       h, v, a, f;

    reg [23:0] rgb;
    reg        de, hs, vs;

    vga_timing timing (.clk(clk_pix), .rst(rst), .hc(hc), .vc(vc), .hs(h), .vs(v), .de(a), .frame(f));

    wire [23:0] pixel = 24'h0080FF;

    always @(posedge clk_pix) begin
        rgb <= a ? pixel : 24'h000000;
        de  <= a;
        hs  <= h;
        vs  <= v;
    end

    hdmi_tx tx (
        .clk27(clk27), .rgb(rgb), .de(de), .hs(hs), .vs(vs),
        .clk_pix(clk_pix), .rst(rst),
        .tmds_clk_p(tmds_clk_p), .tmds_clk_n(tmds_clk_n),
        .tmds_d_p(tmds_d_p), .tmds_d_n(tmds_d_n)
    );
endmodule
