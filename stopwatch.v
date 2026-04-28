//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output reg [5:0] state     //6-bits to represent the highest number 59
);
   
always @(posedge clk or posedge rst) begin

    if (rst) begin //Reset condition
        state <= 6'b000000;
    end
    
    else if (en) begin //Stopwatch behavior
    
        if (state == 6'b111011) begin //Reset at 59
            state <= 6'b000000;
        end
        
        else 
            state <= state + 1;
            
    end
end
    
endmodule