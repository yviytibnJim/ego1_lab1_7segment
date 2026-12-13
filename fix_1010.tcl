# 接完剩下的 xup_or2_1 與 xup_or2_2 並存檔
catch {connect_bd_net [get_bd_ports sw0] [get_bd_pins xup_or2_1/c]}
catch {connect_bd_net [get_bd_ports sw1] [get_bd_pins xup_or2_1/a]}
catch {connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_or2_1/b]}
catch {connect_bd_net [get_bd_pins xup_or2_1/y] [get_bd_pins xup_and3_1/b]}

catch {connect_bd_net [get_bd_ports sw0] [get_bd_pins xup_or2_2/c]}
catch {connect_bd_net [get_bd_pins xup_inv_2/y] [get_bd_pins xup_or2_2/a]}
catch {connect_bd_net [get_bd_pins xup_inv_3/y] [get_bd_pins xup_or2_2/b]}
catch {connect_bd_net [get_bd_pins xup_or2_2/y] [get_bd_pins xup_and3_1/c]}

regenerate_bd_layout
validate_bd_design
save_bd_design
