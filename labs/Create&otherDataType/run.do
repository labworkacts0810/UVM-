#vdel -all -lib work
vlib work
vlog prac_seq_item_tb.sv 
vsim work.prac_seq_item_tb +UVM_VERBOSITY=UVM_LOW -l run.log
run -all
