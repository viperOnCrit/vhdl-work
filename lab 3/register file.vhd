use dlx_types.all;

entity regfile is
port (read_notwrite,clock : in bit;
		regA,regB: in register_index;
	data_in: in dlx_word;
	dataA_out,dataB_out: out dlx_word
);
end entity regfile;

architecture behavior of regfile is
begin
	regFileProcess : process(read_notwrite,clock,regA,regB,data_in) is
	type RegA_matrix is array (0 to 31) of dlx_word;
	begin
		if clock = '1' then
			if read_notwrite = '0' --edit mode
				regA_matrix(regA) <= data_in;
			else      				-- read mode
				dataA_out <= regA_matrix(regA);
			end if;
			dataB_out <= regA_matrix(regB);
		end if;
	end process regFileProcess;
end architecture behavior; 