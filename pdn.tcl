set ::env(FP_PDN_VWIDTH) 1.6
set ::env(FP_PDN_HWIDTH) 1.6
set ::env(FP_PDN_VSPACING) 1.6
set ::env(FP_PDN_HSPACING) 1.6
set ::env(FP_PDN_VPITCH) 20.0
set ::env(FP_PDN_HPITCH) 20.0
set ::env(FP_PDN_VOFFSET) 5.0
set ::env(FP_PDN_HOFFSET) 5.0
pdngen::specify_grid stdcell { 
    name grid 
    rails { 
        met1 {width 0.48 pitch 2.72 offset 0} 
    } 
    straps { 
        met4 {width 1.6 pitch 20.0 offset 5.0} 
    } 
    connect {{met1 met4} {met4 met5}} 
} 
pdngen::specify_grid macro { 
    name ring 
    rings { 
        met4 {width 1.6 spacing 1.6 core_offset 2.0} 
        met5 {width 1.6 spacing 1.6 core_offset 2.0} 
    } 
    straps { 
        met5 {width 1.6 pitch 20.0 offset 5.0} 
    } 
    connect {{met4 met5}} 
}
