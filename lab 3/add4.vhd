use work.dlx_types.all; 

entity add4 is
	port (input: in dlx_word; output: out dlx_word);
end entity add4;

architecture behavior of add4 is
begin
	add4Process : process(input) is
	begin
		output <= (input + 4)**32;
	end process add4Process;
end architecture behavior; 
