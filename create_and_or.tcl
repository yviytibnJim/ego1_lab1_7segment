# 建立 design_and_or Block Design 並自動完成所有接線與頂層設定
create_bd_design "design_and_or"

# 1. 建立輸入與輸出 Ports
create_bd_port -dir I sw0
create_bd_port -dir I sw1
create_bd_port -dir I sw2
create_bd_port -dir I sw3
create_bd_port -dir O y_0
create_bd_port -dir O y_1
create_bd_port -dir O y_2
create_bd_port -dir O y_3
create_bd_port -dir O y_4
create_bd_port -dir O y_5
create_bd_port -dir O y_6

# 2. 建立反向器 (Inverters: ~B, ~C, ~D)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 xup_inv_1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 xup_inv_2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 xup_inv_3

connect_bd_net [get_bd_ports sw1] [get_bd_pins xup_inv_1/a]
connect_bd_net [get_bd_ports sw2] [get_bd_pins xup_inv_2/a]
connect_bd_net [get_bd_ports sw3] [get_bd_pins xup_inv_3/a]

# 3. 段 a (y_0): a = A + C + B*D + ~B*~D
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  xup_or4_0

connect_bd_net [get_bd_ports sw1]       [get_bd_pins xup_and2_0/a]
connect_bd_net [get_bd_ports sw3]       [get_bd_pins xup_and2_0/b]
connect_bd_net [get_bd_pins xup_inv_1/y] [get_bd_pins xup_and2_1/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_1/b]

connect_bd_net [get_bd_ports sw0]        [get_bd_pins xup_or4_0/a]
connect_bd_net [get_bd_ports sw2]        [get_bd_pins xup_or4_0/b]
connect_bd_net [get_bd_pins xup_and2_0/y] [get_bd_pins xup_or4_0/c]
connect_bd_net [get_bd_pins xup_and2_1/y] [get_bd_pins xup_or4_0/d]
connect_bd_net [get_bd_pins xup_or4_0/y]  [get_bd_ports y_0]

# 4. 段 b (y_1): b = ~B + ~C*~D + C*D
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_3
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  xup_or3_0

connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_and2_2/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_2/b]
connect_bd_net [get_bd_ports sw2]        [get_bd_pins xup_and2_3/a]
connect_bd_net [get_bd_ports sw3]        [get_bd_pins xup_and2_3/b]

connect_bd_net [get_bd_pins xup_inv_1/y]  [get_bd_pins xup_or3_0/a]
connect_bd_net [get_bd_pins xup_and2_2/y] [get_bd_pins xup_or3_0/b]
connect_bd_net [get_bd_pins xup_and2_3/y] [get_bd_pins xup_or3_0/c]
connect_bd_net [get_bd_pins xup_or3_0/y]  [get_bd_ports y_1]

# 5. 段 c (y_2): c = B + ~C + D
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 xup_or3_1

connect_bd_net [get_bd_ports sw1]        [get_bd_pins xup_or3_1/a]
connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_or3_1/b]
connect_bd_net [get_bd_ports sw3]        [get_bd_pins xup_or3_1/c]
connect_bd_net [get_bd_pins xup_or3_1/y] [get_bd_ports y_2]

# 6. 段 d (y_3): d = A + ~B*~D + ~B*C + C*~D + B*~C*D
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_4
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_5
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_6
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 xup_and3_0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0  xup_or5_0

connect_bd_net [get_bd_pins xup_inv_1/y] [get_bd_pins xup_and2_4/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_4/b]

connect_bd_net [get_bd_pins xup_inv_1/y] [get_bd_pins xup_and2_5/a]
connect_bd_net [get_bd_ports sw2]        [get_bd_pins xup_and2_5/b]

connect_bd_net [get_bd_ports sw2]        [get_bd_pins xup_and2_6/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_6/b]

connect_bd_net [get_bd_ports sw1]        [get_bd_pins xup_and3_0/a]
connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_and3_0/b]
connect_bd_net [get_bd_ports sw3]        [get_bd_pins xup_and3_0/c]

connect_bd_net [get_bd_ports sw0]         [get_bd_pins xup_or5_0/a]
connect_bd_net [get_bd_pins xup_and2_4/y] [get_bd_pins xup_or5_0/b]
connect_bd_net [get_bd_pins xup_and2_5/y] [get_bd_pins xup_or5_0/c]
connect_bd_net [get_bd_pins xup_and2_6/y] [get_bd_pins xup_or5_0/d]
connect_bd_net [get_bd_pins xup_and3_0/y] [get_bd_pins xup_or5_0/e]
connect_bd_net [get_bd_pins xup_or5_0/y]  [get_bd_ports y_3]

# 7. 段 e (y_4): e = ~B*~D + C*~D
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_7
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_8
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  xup_or2_0

connect_bd_net [get_bd_pins xup_inv_1/y] [get_bd_pins xup_and2_7/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_7/b]

connect_bd_net [get_bd_ports sw2]        [get_bd_pins xup_and2_8/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_8/b]

connect_bd_net [get_bd_pins xup_and2_7/y] [get_bd_pins xup_or2_0/a]
connect_bd_net [get_bd_pins xup_and2_8/y] [get_bd_pins xup_or2_0/b]
connect_bd_net [get_bd_pins xup_or2_0/y]  [get_bd_ports y_4]

# 8. 段 f (y_5): f = A + ~C*~D + B*~C + B*~D
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_9
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_10
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_11
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  xup_or4_1

connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_and2_9/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_9/b]

connect_bd_net [get_bd_ports sw1]        [get_bd_pins xup_and2_10/a]
connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_and2_10/b]

connect_bd_net [get_bd_ports sw1]        [get_bd_pins xup_and2_11/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_11/b]

connect_bd_net [get_bd_ports sw0]          [get_bd_pins xup_or4_1/a]
connect_bd_net [get_bd_pins xup_and2_9/y]  [get_bd_pins xup_or4_1/b]
connect_bd_net [get_bd_pins xup_and2_10/y] [get_bd_pins xup_or4_1/c]
connect_bd_net [get_bd_pins xup_and2_11/y] [get_bd_pins xup_or4_1/d]
connect_bd_net [get_bd_pins xup_or4_1/y]   [get_bd_ports y_5]

# 9. 段 g (y_6): g = A + ~B*C + B*~C + C*~D
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_12
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_13
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_14
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  xup_or4_2

connect_bd_net [get_bd_pins xup_inv_1/y] [get_bd_pins xup_and2_12/a]
connect_bd_net [get_bd_ports sw2]        [get_bd_pins xup_and2_12/b]

connect_bd_net [get_bd_ports sw1]        [get_bd_pins xup_and2_13/a]
connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_and2_13/b]

connect_bd_net [get_bd_ports sw2]        [get_bd_pins xup_and2_14/a]
connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_and2_14/b]

connect_bd_net [get_bd_ports sw0]          [get_bd_pins xup_or4_2/a]
connect_bd_net [get_bd_pins xup_and2_12/y] [get_bd_pins xup_or4_2/b]
connect_bd_net [get_bd_pins xup_and2_13/y] [get_bd_pins xup_or4_2/c]
connect_bd_net [get_bd_pins xup_and2_14/y] [get_bd_pins xup_or4_2/d]
connect_bd_net [get_bd_pins xup_or4_2/y]   [get_bd_ports y_6]

regenerate_bd_layout
validate_bd_design
save_bd_design

# 10. 產生 HDL Wrapper 並加入上板頂層 design_and_or_top.v
make_wrapper -files [get_files D:/vivado_program/LAB1_7_SEGMENT/LAB1_7_SEGMENT.srcs/sources_1/bd/design_and_or/design_and_or.bd] -top
add_files -norecurse D:/vivado_program/LAB1_7_SEGMENT/LAB1_7_SEGMENT.srcs/sources_1/bd/design_and_or/hdl/design_and_or_wrapper.v
add_files -fileset sources_1 -norecurse {D:/vivado_program/LAB1_7_SEGMENT/LAB1_7_SEGMENT.srcs/sources_1/new/design_and_or_top.v}
set_property top design_and_or_top [current_fileset]
update_compile_order -fileset sources_1
