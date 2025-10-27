#setup of all value (make sure they are 0)
force -freeze sim:/alu/operation 0000 0
force -freeze sim:/alu/operand1 16'h00000000 0
force -freeze sim:/alu/operand2 16'h00000000 0
run 100 ns

#       test add
force -freeze sim:/alu/operand1 16'h00005555 0
force -freeze sim:/alu/operand2 16'h55550000 0
run 100 ns

# test negatives
force -freeze sim:/alu/operand1 16'h00000000 0
force -freeze sim:/alu/operand2 16'hFFFFFFFF 0
run 100 ns

# test positive overflow
force -freeze sim:/alu/operand1 16'h7FFFFFFF 0
force -freeze sim:/alu/operand2 16'h00000002 0
run 100 ns

# test negative overflow
force -freeze sim:/alu/operand1 16'h80000000 0
force -freeze sim:/alu/operand2 16'hFFFFFFFE 0
run 100ns


#       test sub
force -freeze sim:/alu/operation 0001 0
force -freeze sim:/alu/operand1 16'h00005555 0
force -freeze sim:/alu/operand2 16'h00005554 0
run 100 ns

#test negative overflow
force -freeze sim:/alu/operand1 16'h80000000 0
force -freeze sim:/alu/operand2 16'h00000002 0
run 100 ns

#test positive overflow
force -freeze sim:/alu/operand1 16'h00000002 0
force -freeze sim:/alu/operand2 16'h80000000 0
run 100 ns

#		test and
force -freeze sim:/alu/operation 0010 0
force -freeze sim:/alu/operand1 16'h0000000A 0
force -freeze sim:/alu/operand2 16'h0000000C 0
run 100 ns



#		test or
force -freeze sim:/alu/operation 0011 0
force -freeze sim:/alu/operand1 16'h0000000A 0
force -freeze sim:/alu/operand2 16'h0000000C 0
run 100 ns


#		test mult
force -freeze sim:/alu/operation 0100 0
force -freeze sim:/alu/operand1 16'h00000002 0
force -freeze sim:/alu/operand2 16'h00000003 0
run 100 ns

#		test positive overflow 
force -freeze sim:/alu/operand1 16'h20000000 0
force -freeze sim:/alu/operand2 16'h10000000 0

