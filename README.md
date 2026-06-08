## Tools
- OpenLane v1.0.2
- OpenROAD (pdgen + PSM)
- SKY130A PDK
- Tcl Scripting
## Results
| Metric | Value |
| Technology | SKY130A 130nm |
| Die Size | 200 x 200 um |
| Standard cells | 328 |
| PDN Nodes | 354 |
| VDD Supply | 1.8V |
| Worst IR Drop | 3.56e-10V |
| Status | Passed |
## Flow
1. RTL Synthesis
2. Floorplan
3. PDN Generation (M1+M4+M5)
4. Routing
5. Status IR Drop Analysis
6. Automated via Tcl script
