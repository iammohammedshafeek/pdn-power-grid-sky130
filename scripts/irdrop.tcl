
read_lef /openlane/designs/pdn_project/runs/run1/tmp/merged.nom.lef
read_def /openlane/designs/pdn_project/runs/run1/tmp/signoff/36-accumulator.p.def

read_liberty /home/shafeek/.ciel/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
analyze_power_grid -net VPWR
set_pdnsim_net_voltage -net VPWR -voltage 1.8
set_pdnsim_net_voltage -net VGND -voltage 0.0
puts "IR Drop Analysis Complete"
exit