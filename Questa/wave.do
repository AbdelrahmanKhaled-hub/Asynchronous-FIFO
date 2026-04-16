onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group Write_signals /ASYNC_FIFO_tb/wrst_n
add wave -noupdate -expand -group Write_signals -color Blue /ASYNC_FIFO_tb/wclk
add wave -noupdate -expand -group Write_signals /ASYNC_FIFO_tb/winc
add wave -noupdate -expand -group Write_signals /ASYNC_FIFO_tb/waddr
add wave -noupdate -expand -group Write_signals -color Red /ASYNC_FIFO_tb/wdata
add wave -noupdate -expand -group Write_signals /ASYNC_FIFO_tb/wclken
add wave -noupdate -expand -group Write_signals -color {Dark Orchid} /ASYNC_FIFO_tb/wfull
add wave -noupdate -expand -group FIFO_RAM -expand /ASYNC_FIFO_tb/DUT/fifo_memory_inst/FIFO
add wave -noupdate -expand -group Binary_pointers -color {Orange Red} /ASYNC_FIFO_tb/DUT/fifo_wr_inst/wptr_bin
add wave -noupdate -expand -group Binary_pointers -color {Orange Red} /ASYNC_FIFO_tb/DUT/fifo_rd_inst/rptr_bin
add wave -noupdate -expand -group Read_signals /ASYNC_FIFO_tb/rrst_n
add wave -noupdate -expand -group Read_signals -color Blue /ASYNC_FIFO_tb/rclk
add wave -noupdate -expand -group Read_signals /ASYNC_FIFO_tb/rinc
add wave -noupdate -expand -group Read_signals /ASYNC_FIFO_tb/raddr
add wave -noupdate -expand -group Read_signals -color Red /ASYNC_FIFO_tb/rdata
add wave -noupdate -expand -group Read_signals /ASYNC_FIFO_tb/rclken
add wave -noupdate -expand -group Read_signals -color {Dark Orchid} /ASYNC_FIFO_tb/rempty
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {91430 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {577500 ps}
