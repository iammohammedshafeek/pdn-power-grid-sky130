set ::env(DESIGN_NAME) "accumulator"
set ::env(VERILOG_FILES) "$::env(DESIGN_DIR)/rtl/accumulator.v"
set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) "20.0"
set ::env(SDC_FILE) "$::env(DESIGN_DIR)/constraints/accumulator.sdc"
set ::env(DIE_AREA) "0 0 200 200"
set ::env(CORE_AREA) "10 10 190 190"
set ::env(CORE_UTILIZATION) 40
set ::env(CORE_ASPECT_RATIO) 1
set ::env(VDD_NETS) "VPWR"
set ::env(GND_NETS) "VGND"
set ::env(VDD_PIN) "VPWR"
set ::env(GND_PIN) "VGND"
set ::env(FP_PDN_IRDROP) 0
set ::env(RUN_IRDROP_REPORT) 0
set ::env(FP_PDN_CFG) "$::env(DESIGN_DIR)/pdn.tcl"
set ::env(FP_PDN_MULTILAYER) 1
set ::env(FP_PDN_CHECK_NODES) 0
set ::env(FP_PDN_ENABLE_RAILS) 1

set ::env(VSRC_LOC_FILES) "" 

set ::env(RUN_DRC) 0
set ::env(RUN_LVS) 0
set ::env(RUN_KLAYOUT) 0