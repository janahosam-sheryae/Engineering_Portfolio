
vlib work

vlog -work work -cover bcesfx -f fifo_files.list


vsim -voptargs=+acc -cover work.top +UVM_TESTNAME=fifo_test

log -r /*
add wave -r /*
view wave

run -all

coverage report -details -output coverage_report2.txt -code bcesfx