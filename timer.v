//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output reg [5:0] state     //6-bits to represent the highest number 59
);

    always @(posedge clk or posedge rst) begin //Start Loop 1
    
        if (rst) begin //Start Loop 2
            state <= 6'b000000; //Reset Condition
        end //End Loop 2
        
        else if (load) begin //Start Loop 3
            state <= load_value; //Loading Behavior
        end //End Loop 3
        
        else if (en) begin //Start Loop 4
        
            if (state == 6'b000000) begin //Start Loop 5
                state <= 6'b000000; //if input is 0, output is 0, otherwise...
            end //End Loop 5
            
            else begin //Start Loop 6
                state <= state - 1; //Countdown behavior
            end //End Loop 6
            
        end //End Loop 4
        
    end //End Loop 1
        
endmodule