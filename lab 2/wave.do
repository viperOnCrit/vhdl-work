onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix hexadecimal /alu/operand1
add wave -noupdate -radix hexadecimal /alu/operand2
add wave -noupdate -radix binary /alu/operation
add wave -noupdate -radix hexadecimal /alu/signed
add wave -noupdate -radix hexadecimal -childformat {{/alu/result(31) -radix hexadecimal} {/alu/result(30) -radix hexadecimal} {/alu/result(29) -radix hexadecimal} {/alu/result(28) -radix hexadecimal} {/alu/result(27) -radix hexadecimal} {/alu/result(26) -radix hexadecimal} {/alu/result(25) -radix hexadecimal} {/alu/result(24) -radix hexadecimal} {/alu/result(23) -radix hexadecimal} {/alu/result(22) -radix hexadecimal} {/alu/result(21) -radix hexadecimal} {/alu/result(20) -radix hexadecimal} {/alu/result(19) -radix hexadecimal} {/alu/result(18) -radix hexadecimal} {/alu/result(17) -radix hexadecimal} {/alu/result(16) -radix hexadecimal} {/alu/result(15) -radix hexadecimal} {/alu/result(14) -radix hexadecimal} {/alu/result(13) -radix hexadecimal} {/alu/result(12) -radix hexadecimal} {/alu/result(11) -radix hexadecimal} {/alu/result(10) -radix hexadecimal} {/alu/result(9) -radix hexadecimal} {/alu/result(8) -radix hexadecimal} {/alu/result(7) -radix hexadecimal} {/alu/result(6) -radix hexadecimal} {/alu/result(5) -radix hexadecimal} {/alu/result(4) -radix hexadecimal} {/alu/result(3) -radix hexadecimal} {/alu/result(2) -radix hexadecimal} {/alu/result(1) -radix hexadecimal} {/alu/result(0) -radix hexadecimal}} -subitemconfig {/alu/result(31) {-height 15 -radix hexadecimal} /alu/result(30) {-height 15 -radix hexadecimal} /alu/result(29) {-height 15 -radix hexadecimal} /alu/result(28) {-height 15 -radix hexadecimal} /alu/result(27) {-height 15 -radix hexadecimal} /alu/result(26) {-height 15 -radix hexadecimal} /alu/result(25) {-height 15 -radix hexadecimal} /alu/result(24) {-height 15 -radix hexadecimal} /alu/result(23) {-height 15 -radix hexadecimal} /alu/result(22) {-height 15 -radix hexadecimal} /alu/result(21) {-height 15 -radix hexadecimal} /alu/result(20) {-height 15 -radix hexadecimal} /alu/result(19) {-height 15 -radix hexadecimal} /alu/result(18) {-height 15 -radix hexadecimal} /alu/result(17) {-height 15 -radix hexadecimal} /alu/result(16) {-height 15 -radix hexadecimal} /alu/result(15) {-height 15 -radix hexadecimal} /alu/result(14) {-height 15 -radix hexadecimal} /alu/result(13) {-height 15 -radix hexadecimal} /alu/result(12) {-height 15 -radix hexadecimal} /alu/result(11) {-height 15 -radix hexadecimal} /alu/result(10) {-height 15 -radix hexadecimal} /alu/result(9) {-height 15 -radix hexadecimal} /alu/result(8) {-height 15 -radix hexadecimal} /alu/result(7) {-height 15 -radix hexadecimal} /alu/result(6) {-height 15 -radix hexadecimal} /alu/result(5) {-height 15 -radix hexadecimal} /alu/result(4) {-height 15 -radix hexadecimal} /alu/result(3) {-height 15 -radix hexadecimal} /alu/result(2) {-height 15 -radix hexadecimal} /alu/result(1) {-height 15 -radix hexadecimal} /alu/result(0) {-height 15 -radix hexadecimal}} /alu/result
add wave -noupdate -radix binary /alu/error
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {318945 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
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
WaveRestoreZoom {127200 ps} {1151200 ps}
