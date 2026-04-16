vlib work
vlog -f src_files.list.txt
vsim -voptargs=+acc work.ASYNC_FIFO_tb
do wave.do
run -all

