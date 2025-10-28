force -freeze sim:/mux/input_0 'h0000000A 0
force -freeze sim:/mux/input_1 'h0000000B 0
force -freeze sim:/mux/which 0 0
run 50 ns

force -freeze sim:/mux/which 1 0
run 50 ns

force -freeze sim:/mux/input_0 'h0000000C 0
force -freeze sim:/mux/input_1 'h0000000D 0
run 50 ns

force -freeze sim:/mux/which 0 0
run 50 ns