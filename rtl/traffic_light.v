module traffic_light_controller(
    input clk,
    input rst,
    input pedestrian_button,
    output reg red,
    output reg yellow,
    output reg green
);

parameter RED_TIME = 5;
parameter GREEN_TIME = 5;
parameter YELLOW_TIME = 2;

reg [1:0] state;
reg [3:0] timer;

parameter RED=0, GREEN=1, YELLOW=2;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        state <= RED;
        timer <= RED_TIME;
    end
    else begin
        if(timer == 0) begin
            case(state)
                RED: begin
                    state <= GREEN;
                    timer <= GREEN_TIME;
                end

                GREEN: begin
                    if(pedestrian_button || timer == 0) begin
        state <= YELLOW;
        timer <= YELLOW_TIME;
    end
end

                YELLOW: begin
                    state <= RED;
                    timer <= RED_TIME;
                end
            endcase
        end
        else
            timer <= timer - 1;
    end
end

always @(*) begin
    red = (state == RED);
    green = (state == GREEN);
    yellow = (state == YELLOW);
end

endmodule