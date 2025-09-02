package ALSU_pkg;
    typedef enum {OR = 0, XOR = 1, ADD = 2, MULTI = 3, SHIFT = 4, ROTATE = 5, INVALID_6 = 6, INVALID_7 = 7} opcode_e;
    class ALSU_class;
        rand logic cin;
        rand logic rst;
        rand logic red_op_A;
        rand logic red_op_B;
        rand logic bypass_A;
        rand logic bypass_B;
        rand logic direction;
        rand logic serial_in;
        rand opcode_e opcode;
        rand logic [2:0] A;
        rand logic [2:0] B;      
         
        constraint c1 {rst dist {0 := 90 , 1 := 10};}
         
        constraint c2 {
                if(opcode == 2 || opcode == 3){
                    A dist {3 := 50 , -4 := 50 , 0 := 50 , [-3:-1] := 10 , [1:2] := 10};
                    B dist {3 := 50 , -4 := 50 , 0 := 50 , [-3:-1] := 10 , [1:2] := 10};
                }
        }
        

        constraint c3 {
                if((opcode == 0 || opcode == 1) && red_op_A){
                    A dist {-4 := 50 , 1 := 50 , 2 := 50 , [-3:-1] := 10 , 0 := 10 ,3 := 10};
                    B == 0;
                 }
        }

        constraint c4 {
                if((opcode == 0 || opcode == 1) && red_op_B){
                    B dist {-4 := 50 , 1 := 50 , 2 := 50 , [-3:-1] := 10 , 0 := 10 ,3 := 10};
                    A == 0;
                 }
        }

        constraint c5 {opcode dist {0 := 70 , 1 := 70 , 2 := 50 , 3 := 50 , 4 := 50 , 5 := 50 , 6 := 15 , 7 := 15};
                red_op_A dist{0 := 50 , 1 := 20};
                red_op_B dist{0 := 50 , 1 := 20};
        }

        constraint c6 {bypass_A dist {0 := 90 , 1 := 10};
                bypass_B dist {0 := 90 , 1 := 10};
        }

     endclass


endpackage