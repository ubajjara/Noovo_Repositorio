#Diretorios

RTL_dir = rtl
TB_dir = tb

#Arquivos

RTL_ar = $(RTL_dir)/porta_and.sv
TB_ar = $(TB_dir)/tb_porta_and.sv

#Arquivo top do testbranch

TOP = tb_porta_and.sv

#verifica sintax
syntax:
	voglan -full64 -kdb -sverilog +lint=all $(RTL_ar) $(TB_ar)

#Compilação
compile: syntax
	vcs -full64 -debug_access+all -kdb $(TOP)

#simulação
run: compile
	./simv

#Wave form
wave: run
	verdi -ssf waves.fsdb

clean:
	rm -rf \
		csrc \
		simv* \
		*.daidir \
		novas* \
		AN.DB \
	    ucli.key \
	    verdi* \
	    DVEfiles \
		.vlogan* \
	    *.fsdb \
	    *.log
