# thanks teach for the start to this code!
# do a write first to register 3, value 0x05050505
force -freeze sim:/regfile/regA 00011 0
force -freeze sim:/regfile/data_in 16'h05050505 0
run 10 ns
force -freeze sim:/regfile/clock 1 0 -cancel {100 ns}
run 100 ns

# now do a read of register 3
force -freeze sim:/regfile/read_notwrite 1 0
run 10 ns
force -freeze sim:/regfile/clock 1 0 -cancel {100 ns}
run 100 ns

# now do a write to reg 5 of 0xaaaaaaaa
force -freeze sim:/regfile/regA 00101 0
force -freeze sim:/regfile/data_in 16'haaaaaaaa 0
force -freeze sim:/regfile/read_notwrite 0 0

run 10 ns
force -freeze sim:/regfile/clock 1 0 -cancel {100 ns}
run 100 ns

# now read both reg3 (on port B) and reg5 (on port A)
force -freeze sim:/regfile/data_in 16'h00000000 0
force -freeze sim:/regfile/regB 00011 0
force -freeze sim:/regfile/read_notwrite 1 0
run 10 ns
force -freeze sim:/regfile/clock 1 0 -cancel {100 ns}
run 100 ns


# alright my turn to code
# overwrite r3 with value 0x70707070
run 10 ns
force -freeze sim:/regfile/read_notwrite 0 0
force -freeze sim:/regfile/regA 00011 0
force -freeze sim:/regfile/data_in 16'h70707070 0
run 10 ns
force -freeze sim:/regfile/clock 1 0 -cancel {100 ns}
run 100 ns

# write into r7 0x6265616E (there is a secret here!)
force -freeze sim:/regfile/regA 00111 0
force -freeze sim:/regfile/data_in 16'h6265616E 0
run 10 ns
force -freeze sim:/regfile/clock 1 0 -cancel {100 ns}
run 100 ns


# read both r3 and r7
run 10 ns
force -freeze sim:/regfile/read_notwrite 1 0
force -freeze sim:/regfile/data_in 16'h00000000 0
force -freeze sim:/regfile/regB 00011 0
run 10 ns
force -freeze sim:/regfile/clock 1 0 -cancel {100 ns}
run 100 ns
