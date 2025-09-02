module ALSU_gold(A ,B ,opcode ,cin ,serial_in ,red_op_A ,red_op_B ,bypass_A, bypass_B ,direction ,clk ,rst ,leds ,out);
    parameter INPUT_PRIORITY = "A",FULL_ADDER = "ON";
    input signed [2:0] A ,B;
    input [2:0] opcode;
    input cin ,serial_in ,red_op_A ,red_op_B ,bypass_A, bypass_B ,direction ,clk ,rst;
    output reg [15:0] leds;
    output reg signed [5:0] out;

    reg [2:0] opcode_reg;
    reg signed [2:0] A_reg, B_reg;
    reg cin_reg ,serial_in_reg ,red_op_A_reg ,red_op_B_reg ,bypass_A_reg, bypass_B_reg ,direction_reg ;

    always @(posedge clk or posedge rst) begin
      if (rst) begin
        A_reg <= 0;
        B_reg <= 0;
        opcode_reg <= 0;
        cin_reg <= 0;
        serial_in_reg <= 0;
        red_op_A_reg <= 0;
        red_op_B_reg <= 0;
        bypass_A_reg <= 0;
        bypass_B_reg <= 0;
        direction_reg <= 0;
      end

      else begin
        A_reg <= A;
        B_reg <= B;
        opcode_reg <= opcode;
        cin_reg <= cin;
        serial_in_reg <= serial_in;
        red_op_A_reg <= red_op_A;
        red_op_B_reg <= red_op_B; 
        bypass_A_reg <= bypass_A;
        bypass_B_reg <= bypass_B;
        direction_reg <= direction;
      end
    end

    assign invalid_red_op = (red_op_A_reg | red_op_B_reg) & (opcode_reg[1] | opcode_reg[2]); 
    assign invalid_opcode = opcode_reg[1] & opcode_reg[2]; 
    assign invalid = invalid_red_op | invalid_opcode; 

  always @(posedge clk or posedge rst) begin
    if(rst) leds <= 0;
    else begin
        if (invalid)
          leds <= ~leds;
        else
          leds <= 0;
    end
  end


    always @(posedge clk or posedge rst) begin
        if(rst) begin 
          out <= 0;
        end

        else begin

          if (bypass_A_reg && bypass_B_reg) begin
            if (INPUT_PRIORITY == "A") out <= A_reg;
            else out <= B_reg;
          end

          else if (bypass_B_reg) out <= B_reg;
             
          else if (bypass_A_reg) out <= A_reg;

          else if (invalid) out <= 0;
        
          else if (red_op_A_reg && red_op_B_reg) begin
            if (INPUT_PRIORITY == "A") begin
              if (opcode_reg==3'b000) out <= |A_reg;
              else if (opcode_reg==3'b001) out <= ^A_reg;
              end
            else if (INPUT_PRIORITY == "B") begin
              if (opcode_reg==3'b000) out <= |B_reg;
              else if (opcode_reg==3'b001) out <= ^B_reg;
              end
            end 

          else if (red_op_A_reg) begin
            if (opcode_reg==3'b000) out <= |A_reg;
            else if (opcode_reg==3'b001) out <= ^A_reg;
          end

           else if (red_op_B_reg) begin
            if (opcode_reg==3'b000) out <= |B_reg; 
            else if (opcode_reg==3'b001) out <= ^B_reg;
          end

          else begin
            case (opcode)

                3'b000: out <= A_reg | B_reg;
                3'b001: out <= A_reg ^ B_reg;
                3'b010: begin
                  if(FULL_ADDER == "ON") out <= A_reg +B_reg + cin_reg;
                  else out <= A_reg +B_reg;
                end    
                3'b011: out <= A_reg * B_reg;
                3'b100: begin
                  if (direction_reg) out <= {out[4:0],serial_in_reg};
                  else out <= {serial_in_reg,out[5:1]};
                end
                3'b101: begin
                  if (direction_reg) out <= {out[4:0],out[5]};
                  else out <= {out[0],out[5:1]};
                end

            endcase
           end
             
        end

    end


endmodule