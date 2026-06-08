# ============================================================ 
# Master PDN Flow Automation 
# Usage: openroad -exit scripts/run_pdn_flow.tcl
# Design: accumulator
# PDK: SKY130A
# Date: March 2026
# Author: Shafeek 
# ============================================================ 

set DESIGN_NAME "accumulator" 
set VDD_NET "VPWR" 
set GND_NET "VGND" 
set VDD_VOLTAGE 1.8 
set GND_VOLTAGE 0.0 
set RUN_TAG "run1" 
set BASE_DIR "/openlane/designs/pdn_project" 
set RUN_DIR "$BASE_DIR/runs/$RUN_TAG" 
set REPORT_DIR "$BASE_DIR/reports" 

file mkdir $REPORT_DIR 

puts "============================================" 
puts " PDN Flow Starting — $DESIGN_NAME" 
puts " Run: $RUN_TAG | VDD: $VDD_VOLTAGE V" 
puts "============================================" 

# Step 1 — Read files 
puts "\n\[STEP 1\] Reading design files..." 
read_liberty /home/shafeek/.ciel/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib 
read_lef $RUN_DIR/tmp/merged.nom.lef 
read_def $RUN_DIR/tmp/signoff/36-accumulator.p.def 
puts "\[INFO\] Design loaded successfully" 

# Step 2 — Set voltages 
puts "\n\[STEP 2\] Setting voltage sources..." 
set_pdnsim_net_voltage -net $VDD_NET -voltage $VDD_VOLTAGE 
set_pdnsim_net_voltage -net $GND_NET -voltage $GND_VOLTAGE 
puts "\[INFO\] $VDD_NET = $VDD_VOLTAGE V" 
puts "\[INFO\] $GND_NET = $GND_VOLTAGE V" 

# Step 3 — Analyze VDD 
puts "\n\[STEP 3\] Analyzing $VDD_NET network..." 
analyze_power_grid -net $VDD_NET  
puts "\[INFO\] $VDD_NET analysis done" 

# Step 4 — Analyze GND 
puts "\n\[STEP 4\] Analyzing $GND_NET network..." 
analyze_power_grid -net $GND_NET 
puts "\[INFO\] $GND_NET analysis done" 

# Step 5 — Check grid 
puts "\n\[STEP 5\] Checking power grid..." 
check_power_grid -net $VDD_NET 

# Step 6 — Save summary 
puts "\n\[STEP 6\] Saving summary report..." 
set fh [open $REPORT_DIR/pdn_summary_${RUN_TAG}.txt w] 
puts $fh "============================================" 
puts $fh " PDN ANALYSIS SUMMARY" 
puts $fh " Design : $DESIGN_NAME" 
puts $fh " Run : $RUN_TAG" 
puts $fh " PDK : SKY130A" 
puts $fh " Date : [clock format [clock seconds]]" 
puts $fh "============================================" 
puts $fh " VDD : $VDD_VOLTAGE V" 
puts $fh " Reports : $REPORT_DIR" 
puts $fh "============================================" 
close $fh 

puts "" 
puts "============================================" 
puts " ✅ PDN Flow Complete!" 
puts " Reports saved to: $REPORT_DIR" 
puts "============================================" 
exit 