# project name
name tmp
# execution graph
job 2   -post { extract_vars "$nodedir" n2_des.out 2 }  -o n2_des "sdevice pp2_des.cmd"
job 4   -post { extract_vars "$nodedir" n4_des.out 4 }  -o n4_des "sdevice pp4_des.cmd"
job 3   -post { extract_vars "$nodedir" n3_vis.out 3 }  -o n3_vis "svisual n3_vis.tcl"
job 1   -post { extract_vars "$nodedir" n1_dvs.out 1 }  -o n1_dvs "sde -e -l n1_dvs.cmd"
check sde_dvs.cmd 1773651139
check sde_dvs.bnd 1771043833
check IdVg_des.cmd 1773651137
check sdevice_des.cmd 1773651133
check global_tooldb 1643313649
check gtree.dat 1773634699
# included files
