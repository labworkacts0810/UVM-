#vdel -all -lib work
vlib work
vlog seq_item3_tb.sv 
vsim work.seq_item_tb +UVM_VERBOSITY=UVM_LOW -l run.log
run -all
