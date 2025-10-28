force -freeze sim:/dlx_register/clock 0 0
force -freeze sim:/dlx_register/in_val 16'h0000000A 0
run 50 ns
force -freeze sim:/dlx_register/clock 1 0
run 50 ns
force -freeze sim:/dlx_register/in_val 16'h0000000F 0
run 50 ns

