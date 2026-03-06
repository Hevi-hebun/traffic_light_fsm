`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
reg rst;
reg pedestrian_button;

wire red;
wire yellow;
wire green;

traffic_light_controller uut(
    .clk(clk),
    .rst(rst),
    .pedestrian_button(pedestrian_button),
    .red(red),
    .yellow(yellow),
    .green(green)
);

initial begin
    $dumpfile("traffic.vcd");
    $dumpvars(0, traffic_light_tb);
end

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst = 1;
    pedestrian_button = 0;

    #10 rst = 0;

    #40 pedestrian_button = 1;
    #10 pedestrian_button = 0;

    #200 $finish;
end

endmodule