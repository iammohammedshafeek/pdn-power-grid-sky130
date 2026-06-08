# Clock definition — 50 MHz
create_clock -name clk -period 20.0 [get_ports clk]
# Input/output delays (30% of clock period)
set_input_delay -clock clk 6.0 [get_ports {rst_n en data_in}]
set_output_delay -clock clk 6.0 [get_ports {accum_out overflow}]
# Drive strength and load
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 [all_inputs]
set_load 0.05 [all_outputs]
