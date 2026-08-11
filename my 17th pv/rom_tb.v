`timescale 1ns/1ps

module rom_tb;

    reg  [2:0] address;
    wire [7:0] data;

    // Instantiate ROM
    rom uut (
        .address(address),
        .data(data)
    );

    initial begin
        $display("ROM Testbench");
        $display("-------------------------");
        $display("Time\tAddress\tData");
        $display("-------------------------");

        // Test all ROM addresses
        address = 3'b000; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        address = 3'b001; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        address = 3'b010; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        address = 3'b011; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        address = 3'b100; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        address = 3'b101; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        address = 3'b110; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        address = 3'b111; #10;
        $display("%0t\t%03b\t%02h", $time, address, data);

        $display("-------------------------");
        $display("ROM simulation completed.");
        
        $finish;
    end

endmodule