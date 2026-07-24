`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
reg reset;
wire red;
wire yellow;
wire green;

traffic_light uut (
    .clk(clk),
    .reset(reset),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;

    #10 reset = 0;

    #60;

    $finish;
end

initial begin
    $display("Time\tRed Yellow Green");
    $monitor("%0t\t%b     %b      %b", $time, red, yellow, green);
end

endmodule