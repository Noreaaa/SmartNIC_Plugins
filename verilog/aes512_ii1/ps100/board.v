module board(input sysclk,output [3:0] led);
    wire clk,raw,feedback,locked;
    MMCME2_BASE #(.CLKIN1_PERIOD(8.0),.CLKFBOUT_MULT_F(6.0),.CLKOUT0_DIVIDE_F(10.0))
      mm(.CLKIN1(sysclk),.CLKFBIN(feedback),.CLKFBOUT(feedback),.CLKOUT0(raw),
         .RST(1'b0),.PWRDWN(1'b0),.LOCKED(locked));
    wire [3:0] fclk,frst;
    PS7 ps(.FCLKCLK(fclk),.FCLKRESETN(frst),.FCLKCLKTRIGN(4'hf),.FPGAIDLEN(1'b1));
    BUFG bufclk(.I(fclk[0]),.O(clk));
    // H16 MMCM remains an independent control. It cannot reset the AES clock domain.
    wire shadow;
    BUFG shadow_buf(.I(raw),.O(shadow));
    reg [31:0] shadow_ticks=0;
    always @(posedge shadow) shadow_ticks<=shadow_ticks+1;
    reg [31:0] ticks=0;
    always @(posedge clk) ticks<=ticks+1;
    // Synchronize FCLKRESETN0, then distribute active-high resets at equal depth.
    (* ASYNC_REG="TRUE", SHREG_EXTRACT="NO" *) reg [1:0] lock_sync=0;
    (* SHREG_EXTRACT="NO" *) reg [4:0] startup=0;
    (* KEEP="TRUE" *) reg rst=1;
    always @(posedge clk) begin
        lock_sync <= {lock_sync[0],frst[0]};
        startup <= lock_sync[1] ? {startup[3:0],1'b1} : 0;
        rst <= !startup[4];
    end
    localparam N=1048576;
    reg [23:0] t=0,sent=0,received=0,last=0;
    reg done=0,stall=0,bad_data=0,bad_time=0;
    (* rom_style="block" *) reg [639:0] source[0:1023];
    (* rom_style="block" *) reg [511:0] golden[0:1023];
    initial begin
        $readmemh("src.mem",source);
        $readmemh("ref.mem",golden);
    end
    reg [639:0] x_rom;
    (* DONT_TOUCH="TRUE" *) reg [639:0] x;
    reg [511:0] ref_q,actual,expected;
    reg check=0;
    reg [15:0] errors=0;
    wire [511:0] y;
    wire ready,valid;
    wire start=!rst && t>=2 && t<=N+1;
    wire due=t>=12 && t<=N+11;
    wire [9:0] ref_addr=t[9:0]-10'd11;
    aes512 dut(clk,rst,start,x[639:128],x[127:0],y,ready,valid);
    integer i;
    always @(posedge clk) begin
        x<=x_rom;
        x_rom<=source[t[9:0]];
        ref_q<=golden[ref_addr];
        actual<=y;
        expected<=ref_q;
        check<=!rst && valid;
        for(i=0;i<16;i=i+1)
            errors[i]<=check && (actual[32*i+:32]!=expected[32*i+:32]);
        if(rst) begin
            t<=0; sent<=0; received<=0; last<=0; done<=0;
            stall<=0; bad_time<=0; bad_data<=0; errors<=0; check<=0;
        end else if(done) begin
            t<=0; sent<=0; received<=0; last<=0; done<=0;
            stall<=0; bad_time<=0; bad_data<=0; errors<=0; check<=0;
        end else begin
            t<=t+1;
            if(start && ready) sent<=sent+1;
            if(start && !ready) stall<=1;
            if(valid) begin received<=received+1; last<=t-2; end
            if(valid!=due) bad_time<=1;
            if(|errors) bad_data<=1;
            if(t==N+17) done<=1;
        end
    end
    wire pass=done && !stall && !bad_time && !bad_data && sent==N && received==N && last==N+9;
    assign led={done && !pass,pass,done,!rst};
    wire cap,shift,sel,drck;
    // Independent observer upstream of MMCM. No reset from the DUT.
    (* ASYNC_REG="TRUE", SHREG_EXTRACT="NO" *) reg [2:0] lk=0, rs=7;
    reg [31:0] loss=0,rise125=0;
    always @(posedge sysclk) begin
        lk<={lk[1:0],locked};
        rs<={rs[1:0],rst};
        if(lk[2] && !lk[1]) loss<=loss+1;
        if(!rs[2] && rs[1]) rise125<=rise125+1;
    end
    // t: synchronized PS reset low clears startup. t+1: rst asserted.
    // t+2: datapath consumes rst. Check delayed falling edge independently.
    (* SHREG_EXTRACT="NO" *) reg [2:0] hist=0;
    reg prev_rst=1,prev_done=0;
    reg [31:0] falls=0,rises=0,matched=0,cleared=0,starts=0,finished=0,failed=0,mismatch=0;
    always @(posedge clk) begin
        hist<={hist[1:0],lock_sync[1]};
        prev_rst<=rst;
        prev_done<=done;
        if(hist[0] && !lock_sync[1]) falls<=falls+1;
        if(!prev_rst && rst) begin
            rises<=rises+1;
            if(hist[2] && !hist[1]) matched<=matched+1;
            if(done) cleared<=cleared+1;
        end
        if(prev_rst && !rst) starts<=starts+1;
        if(done && !prev_done) begin
            finished<=finished+1;
            if(!pass) failed<=failed+1;
        end
        if(|errors) mismatch<=mismatch+1;
    end
    reg [455:0] snapshot=0;
    BSCANE2 #(.JTAG_CHAIN(1)) tap(.CAPTURE(cap),.SHIFT(shift),.SEL(sel),
        .DRCK(drck),.TDO(snapshot[0]));
    always @(posedge drck) if(sel) begin
        if(cap) snapshot<={16'hf100,ticks,shadow_ticks,loss,rise125,falls,rises,matched,cleared,
            starts,finished,failed,mismatch,sent,received,lk[1],rs[1],rst,
            stall,bad_time,bad_data,done,pass};
        else if(shift) snapshot<={1'b0,snapshot[455:1]};
    end
endmodule


