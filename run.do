vlib work
vlog +define+SIM -f src_files.list +cover 
vsim -voptargs=+acc work.top -classdebug -uvmcontrol=all -cover
add wave /top/SPI_slaveif/*
coverage save top.ucdb -onexit 
run -all


coverage exclude -src SPI_slave.sv -line 37 -code b
coverage exclude -src SPI_slave.sv -line 38 -code s
coverage exclude -src SPI_slave.sv -line 29 -code b
coverage exclude -src SPI_slave.sv -line 79 -code b
