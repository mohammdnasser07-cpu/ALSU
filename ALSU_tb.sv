import ALSU_pkg::*;

module ALSU_tb();
    logic clk;
    logic rst_tb;
    logic cin_tb;
    logic serial_in_tb;
    logic red_op_A_tb;
    logic red_op_B_tb;
    logic bypass_A_tb;
    logic bypass_B_tb;
    logic direction_tb;
    logic signed [2:0] A_tb, B_tb;
    logic [2:0] opcode_tb;
    logic [15:0] leds_tb;
    logic signed [5:0] out_tb;

    int error_count , correct_count;

    logic [15:0] leds_exp;
    logic signed [5:0] out_exp;

    ALSU DUT (A_tb, B_tb, cin_tb, serial_in_tb, red_op_A_tb, red_op_B_tb, opcode_tb, bypass_A_tb, bypass_B_tb, clk, rst_tb, direction_tb, leds_tb, out_tb);
    ALSU_gold dut (A_tb ,B_tb ,opcode_tb ,cin_tb ,serial_in_tb ,red_op_A_tb ,red_op_B_tb ,bypass_A_tb, bypass_B_tb ,direction_tb ,clk ,rst_tb ,leds_exp ,out_exp);
    initial begin
        clk = 0;
        forever #1 clk = ~clk;
    end

    ALSU_class opj;

    initial begin
        A_tb = 0;
        B_tb = 0;
        opcode_tb = 0;
        cin_tb = 0;
        serial_in_tb = 0;
        red_op_A_tb = 0;
        red_op_B_tb = 0;
        bypass_A_tb = 0;
        bypass_B_tb = 0;
        direction_tb = 0;
        error_count = 0;
        correct_count = 0; 

        assert_reset;

        opj = new();

         for (int i = 0 ;i<200 ; i++) begin
            assert(opj.randomize());

            rst_tb = opj.rst;
            A_tb = opj.A;
            B_tb = opj.B;
            opcode_tb = opj.opcode;
            cin_tb = opj.cin;
            serial_in_tb = opj.serial_in;
            red_op_A_tb = opj.red_op_A;
            red_op_B_tb = opj.red_op_B;
            bypass_A_tb = opj.bypass_A;
            bypass_B_tb = opj.bypass_B;
            direction_tb = opj.direction;

            check_result();
         end


        $display("correct_count = %d ,error_count = %d", correct_count ,error_count);
        $stop;
    end

    task check_result ();
        @(negedge clk);
        @(negedge clk); 
        if (out_tb == out_exp && leds_tb == leds_exp) begin
             correct_count++;
           //  $display(" A_tb = %d, B_tb = %d ,opcode_tb = %d ,cin_tb = %d ,serial_in_tb = %d ,red_op_A_tb = %d ,red_op_B_tb = %d ,bypass_A_tb = %d ,bypass_B_tb = %d ,direction_tb = %d ,rst_tb = %d ,leds_tb = %d ,out_tb = %d",A_tb ,B_tb ,opcode_tb ,cin_tb ,serial_in_tb ,red_op_A_tb ,red_op_B_tb ,bypass_A_tb ,bypass_B_tb ,direction_tb ,rst_tb ,leds_tb ,out_tb);
             //$display(" A_tb = %d, B_tb = %d ,opcode_tb = %d ,cin_tb = %d ,serial_in_tb = %d ,red_op_A_tb = %d ,red_op_B_tb = %d ,bypass_A_tb = %d ,bypass_B_tb = %d ,direction_tb = %d ,rst_tb = %d ,leds_exp = %d ,out_exp = %d,",A_tb ,B_tb ,opcode_tb ,cin_tb ,serial_in_tb ,red_op_A_tb ,red_op_B_tb ,bypass_A_tb ,bypass_B_tb ,direction_tb ,rst_tb ,leds_exp ,out_exp);
        end
        else begin 
            $display("There is an error");
            $display(" A_tb = %d, B_tb = %d ,opcode_tb = %d ,cin_tb = %d ,serial_in_tb = %d ,red_op_A_tb = %d ,red_op_B_tb = %d ,bypass_A_tb = %d ,bypass_B_tb = %d ,direction_tb = %d ,rst_tb = %d ,leds_tb = %d ,out_tb = %d",A_tb ,B_tb ,opcode_tb ,cin_tb ,serial_in_tb ,red_op_A_tb ,red_op_B_tb ,bypass_A_tb ,bypass_B_tb ,direction_tb ,rst_tb ,leds_tb ,out_tb);
            $display(" A_tb = %d, B_tb = %d ,opcode_tb = %d ,cin_tb = %d ,serial_in_tb = %d ,red_op_A_tb = %d ,red_op_B_tb = %d ,bypass_A_tb = %d ,bypass_B_tb = %d ,direction_tb = %d ,rst_tb = %d ,leds_exp = %d ,out_exp = %d,",A_tb ,B_tb ,opcode_tb ,cin_tb ,serial_in_tb ,red_op_A_tb ,red_op_B_tb ,bypass_A_tb ,bypass_B_tb ,direction_tb ,rst_tb ,leds_exp ,out_exp);
            error_count++;
        end
    endtask

    task assert_reset;
        rst_tb = 1;
        check_result();
        rst_tb = 0;
    endtask
 
endmodule