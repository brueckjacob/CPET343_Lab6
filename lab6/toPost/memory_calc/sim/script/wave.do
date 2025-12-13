echo "Running wave.do..."
onerror {resume}
radix define States {
    "7'b1000000" "0" -color "red",
    "7'b1111001" "1" -color "red",
    "7'b0100100" "2" -color "red",
    "7'b0110000" "3" -color "red",
    "7'b0011001" "4" -color "red",
    "7'b0010010" "5" -color "red",
    "7'b0000010" "6" -color "red",
    "7'b1111000" "7" -color "red",
    "7'b0000000" "8" -color "red",
    "7'b0011000" "9" -color "red",
    "7'b0001000" "A" -color "red",
    "7'b0000011" "B" -color "red",
    "7'b1000110" "C" -color "red",
    "7'b0100001" "D" -color "red",
    "7'b0000110" "E" -color "red",
    "7'b0001110" "F" -color "red",
    -default default
}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {Top Level Inputs}
add wave -noupdate /top_tb/clk
add wave -noupdate /top_tb/reset
add wave -noupdate -radix hexadecimal /top_tb/sw
add wave -noupdate /top_tb/execute_btn
add wave -noupdate /top_tb/mr_btn
add wave -noupdate /top_tb/ms_btn
add wave -noupdate -divider {Top Level Outputs}
add wave -noupdate /top_tb/state_led
add wave -noupdate -radix States /top_tb/seg_hunds
add wave -noupdate -radix States /top_tb/seg_tens
add wave -noupdate -radix States /top_tb/seg_ones
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {50000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 250
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {1500 ns}