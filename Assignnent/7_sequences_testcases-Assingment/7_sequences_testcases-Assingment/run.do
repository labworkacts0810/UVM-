vlib work
vlog top.sv 
vsim work.tb_top  +UVM_TESTNAME=test1 +UVM_VERBOSITY=UVM_HIGH -l run.log
run -all 