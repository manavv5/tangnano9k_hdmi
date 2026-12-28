module hdmi_tx (
    input  wire        clk27,
    input  wire [23:0] rgb,
    input  wire        de,
    input  wire        hs,
    input  wire        vs,
    output wire        clk_pix,
    output wire        rst,
    output wire        tmds_clk_p,
    output wire        tmds_clk_n,
    output wire [2:0]  tmds_d_p,
    output wire [2:0]  tmds_d_n
);
    wire clk_ser;
    wire lock;

    rPLL #(
        .FCLKIN("27"),
        .DEVICE("GW1NR-9C"),
        .IDIV_SEL(2),
        .FBDIV_SEL(13),
        .ODIV_SEL(4),
        .DYN_IDIV_SEL("false"),
        .DYN_FBDIV_SEL("false"),
        .DYN_ODIV_SEL("false"),
        .PSDA_SEL("0000"),
        .DYN_DA_EN("false"),
        .DUTYDA_SEL("1000"),
        .CLKOUT_FT_DIR(1'b1),
        .CLKOUTP_FT_DIR(1'b1),
        .CLKOUT_DLY_STEP(0),
        .CLKOUTP_DLY_STEP(0),
        .CLKFB_SEL("internal"),
        .CLKOUT_BYPASS("false"),
        .CLKOUTP_BYPASS("false"),
        .CLKOUTD_BYPASS("false"),
        .DYN_SDIV_SEL(2),
        .CLKOUTD_SRC("CLKOUT"),
        .CLKOUTD3_SRC("CLKOUT")
    ) pll (
        .CLKIN(clk27),
        .CLKFB(1'b0),
        .RESET(1'b0),
        .RESET_P(1'b0),
        .FBDSEL(6'b000000),
        .IDSEL(6'b000000),
        .ODSEL(6'b000000),
        .PSDA(4'b0000),
        .DUTYDA(4'b0000),
        .FDLY(4'b0000),
        .CLKOUT(clk_ser),
        .LOCK(lock),
        .CLKOUTP(),
        .CLKOUTD(),
        .CLKOUTD3()
    );

    CLKDIV #(.DIV_MODE("5")) div5 (
        .HCLKIN(clk_ser),
        .RESETN(lock),
        .CALIB(1'b0),
        .CLKOUT(clk_pix)
    );

    reg [3:0] rst_sr = 4'b0000;
    always @(posedge clk_pix or negedge lock) begin
        if (!lock) rst_sr <= 4'b0000;
        else       rst_sr <= {rst_sr[2:0], 1'b1};
    end
    assign rst = ~rst_sr[3];

    wire [9:0] t_blue, t_green, t_red;

    tmds_encoder enc_b (.clk(clk_pix), .d(rgb[7:0]),   .c0(hs),   .c1(vs),   .de(de), .q(t_blue));
    tmds_encoder enc_g (.clk(clk_pix), .d(rgb[15:8]),  .c0(1'b0), .c1(1'b0), .de(de), .q(t_green));
    tmds_encoder enc_r (.clk(clk_pix), .d(rgb[23:16]), .c0(1'b0), .c1(1'b0), .de(de), .q(t_red));

    wire s_blue, s_green, s_red, s_clk;

    OSER10 ser_b (
        .Q(s_blue), .PCLK(clk_pix), .FCLK(clk_ser), .RESET(rst),
        .D0(t_blue[0]), .D1(t_blue[1]), .D2(t_blue[2]), .D3(t_blue[3]), .D4(t_blue[4]),
        .D5(t_blue[5]), .D6(t_blue[6]), .D7(t_blue[7]), .D8(t_blue[8]), .D9(t_blue[9])
    );
    OSER10 ser_g (
        .Q(s_green), .PCLK(clk_pix), .FCLK(clk_ser), .RESET(rst),
        .D0(t_green[0]), .D1(t_green[1]), .D2(t_green[2]), .D3(t_green[3]), .D4(t_green[4]),
        .D5(t_green[5]), .D6(t_green[6]), .D7(t_green[7]), .D8(t_green[8]), .D9(t_green[9])
    );
    OSER10 ser_r (
        .Q(s_red), .PCLK(clk_pix), .FCLK(clk_ser), .RESET(rst),
        .D0(t_red[0]), .D1(t_red[1]), .D2(t_red[2]), .D3(t_red[3]), .D4(t_red[4]),
        .D5(t_red[5]), .D6(t_red[6]), .D7(t_red[7]), .D8(t_red[8]), .D9(t_red[9])
    );
    OSER10 ser_c (
        .Q(s_clk), .PCLK(clk_pix), .FCLK(clk_ser), .RESET(rst),
        .D0(1'b1), .D1(1'b1), .D2(1'b1), .D3(1'b1), .D4(1'b1),
        .D5(1'b0), .D6(1'b0), .D7(1'b0), .D8(1'b0), .D9(1'b0)
    );

    ELVDS_OBUF ob_b (.I(s_blue),  .O(tmds_d_p[0]), .OB(tmds_d_n[0]));
    ELVDS_OBUF ob_g (.I(s_green), .O(tmds_d_p[1]), .OB(tmds_d_n[1]));
    ELVDS_OBUF ob_r (.I(s_red),   .O(tmds_d_p[2]), .OB(tmds_d_n[2]));
    ELVDS_OBUF ob_c (.I(s_clk),   .O(tmds_clk_p),  .OB(tmds_clk_n));
endmodule
