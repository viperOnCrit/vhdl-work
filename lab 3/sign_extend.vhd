use work.dva.all; 
entity sign_extend is
	port (input: in half_word; output: out dlx_word);
end entity sign_extend;

architecture behavior of dlx_register is
begin
		signExtendProcess : process(half_word, dlx_word) is
		begin
			output <= bc_sext(half_world, 32);
		end process signExtendProcess;
end architecture behavior;
-- use bv_sext