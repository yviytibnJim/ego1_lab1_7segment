
################################################################
# This is a generated script based on design: design_and_or
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2019.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_msg_id "BD_TCL-109" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_and_or_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7a35tcsg324-1
   set_property BOARD_PART e-elements.com:ego1:part0:1.0 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name design_and_or

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_msg_id "BD_TCL-001" "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_msg_id "BD_TCL-002" "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_msg_id "BD_TCL-003" "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_msg_id "BD_TCL-004" "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_msg_id "BD_TCL-005" "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_msg_id "BD_TCL-114" "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set sw0 [ create_bd_port -dir I sw0 ]
  set sw1 [ create_bd_port -dir I sw1 ]
  set sw2 [ create_bd_port -dir I sw2 ]
  set sw3 [ create_bd_port -dir I sw3 ]
  set y_0 [ create_bd_port -dir O y_0 ]
  set y_1 [ create_bd_port -dir O y_1 ]
  set y_2 [ create_bd_port -dir O y_2 ]
  set y_3 [ create_bd_port -dir O y_3 ]
  set y_4 [ create_bd_port -dir O y_4 ]
  set y_5 [ create_bd_port -dir O y_5 ]
  set y_6 [ create_bd_port -dir O y_6 ]

  # Create instance: xup_and2_0, and set properties
  set xup_and2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_0 ]

  # Create instance: xup_and2_1, and set properties
  set xup_and2_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_1 ]

  # Create instance: xup_and2_2, and set properties
  set xup_and2_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_2 ]

  # Create instance: xup_and2_3, and set properties
  set xup_and2_3 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_3 ]

  # Create instance: xup_and2_4, and set properties
  set xup_and2_4 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_4 ]

  # Create instance: xup_and2_5, and set properties
  set xup_and2_5 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_5 ]

  # Create instance: xup_and2_6, and set properties
  set xup_and2_6 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_6 ]

  # Create instance: xup_and2_7, and set properties
  set xup_and2_7 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_7 ]

  # Create instance: xup_and2_8, and set properties
  set xup_and2_8 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_8 ]

  # Create instance: xup_and2_9, and set properties
  set xup_and2_9 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_9 ]

  # Create instance: xup_and2_10, and set properties
  set xup_and2_10 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_10 ]

  # Create instance: xup_and2_11, and set properties
  set xup_and2_11 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_11 ]

  # Create instance: xup_and2_12, and set properties
  set xup_and2_12 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_12 ]

  # Create instance: xup_and2_13, and set properties
  set xup_and2_13 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_13 ]

  # Create instance: xup_and2_14, and set properties
  set xup_and2_14 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 xup_and2_14 ]

  # Create instance: xup_and3_0, and set properties
  set xup_and3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 xup_and3_0 ]

  # Create instance: xup_inv_1, and set properties
  set xup_inv_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 xup_inv_1 ]

  # Create instance: xup_inv_2, and set properties
  set xup_inv_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 xup_inv_2 ]

  # Create instance: xup_inv_3, and set properties
  set xup_inv_3 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 xup_inv_3 ]

  # Create instance: xup_or2_0, and set properties
  set xup_or2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 xup_or2_0 ]

  # Create instance: xup_or3_0, and set properties
  set xup_or3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 xup_or3_0 ]

  # Create instance: xup_or3_1, and set properties
  set xup_or3_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 xup_or3_1 ]

  # Create instance: xup_or4_0, and set properties
  set xup_or4_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 xup_or4_0 ]

  # Create instance: xup_or4_1, and set properties
  set xup_or4_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 xup_or4_1 ]

  # Create instance: xup_or4_2, and set properties
  set xup_or4_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 xup_or4_2 ]

  # Create instance: xup_or5_0, and set properties
  set xup_or5_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0 xup_or5_0 ]

  # Create port connections
  connect_bd_net -net sw0_1 [get_bd_ports sw0] [get_bd_pins xup_or4_0/a] [get_bd_pins xup_or4_1/a] [get_bd_pins xup_or4_2/a] [get_bd_pins xup_or5_0/a]
  connect_bd_net -net sw1_1 [get_bd_ports sw1] [get_bd_pins xup_and2_0/a] [get_bd_pins xup_and2_10/a] [get_bd_pins xup_and2_11/a] [get_bd_pins xup_and2_13/a] [get_bd_pins xup_and3_0/a] [get_bd_pins xup_inv_1/a] [get_bd_pins xup_or3_1/a]
  connect_bd_net -net sw2_1 [get_bd_ports sw2] [get_bd_pins xup_and2_12/b] [get_bd_pins xup_and2_14/a] [get_bd_pins xup_and2_3/a] [get_bd_pins xup_and2_5/b] [get_bd_pins xup_and2_6/a] [get_bd_pins xup_and2_8/a] [get_bd_pins xup_inv_2/a] [get_bd_pins xup_or4_0/b]
  connect_bd_net -net sw3_1 [get_bd_ports sw3] [get_bd_pins xup_and2_0/b] [get_bd_pins xup_and2_3/b] [get_bd_pins xup_and3_0/c] [get_bd_pins xup_inv_3/a] [get_bd_pins xup_or3_1/c]
  connect_bd_net -net xup_and2_0_y [get_bd_pins xup_and2_0/y] [get_bd_pins xup_or4_0/c]
  connect_bd_net -net xup_and2_10_y [get_bd_pins xup_and2_10/y] [get_bd_pins xup_or4_1/c]
  connect_bd_net -net xup_and2_11_y [get_bd_pins xup_and2_11/y] [get_bd_pins xup_or4_1/d]
  connect_bd_net -net xup_and2_12_y [get_bd_pins xup_and2_12/y] [get_bd_pins xup_or4_2/b]
  connect_bd_net -net xup_and2_13_y [get_bd_pins xup_and2_13/y] [get_bd_pins xup_or4_2/c]
  connect_bd_net -net xup_and2_14_y [get_bd_pins xup_and2_14/y] [get_bd_pins xup_or4_2/d]
  connect_bd_net -net xup_and2_1_y [get_bd_pins xup_and2_1/y] [get_bd_pins xup_or4_0/d]
  connect_bd_net -net xup_and2_2_y [get_bd_pins xup_and2_2/y] [get_bd_pins xup_or3_0/b]
  connect_bd_net -net xup_and2_3_y [get_bd_pins xup_and2_3/y] [get_bd_pins xup_or3_0/c]
  connect_bd_net -net xup_and2_4_y [get_bd_pins xup_and2_4/y] [get_bd_pins xup_or5_0/b]
  connect_bd_net -net xup_and2_5_y [get_bd_pins xup_and2_5/y] [get_bd_pins xup_or5_0/c]
  connect_bd_net -net xup_and2_6_y [get_bd_pins xup_and2_6/y] [get_bd_pins xup_or5_0/d]
  connect_bd_net -net xup_and2_7_y [get_bd_pins xup_and2_7/y] [get_bd_pins xup_or2_0/a]
  connect_bd_net -net xup_and2_8_y [get_bd_pins xup_and2_8/y] [get_bd_pins xup_or2_0/b]
  connect_bd_net -net xup_and2_9_y [get_bd_pins xup_and2_9/y] [get_bd_pins xup_or4_1/b]
  connect_bd_net -net xup_and3_0_y [get_bd_pins xup_and3_0/y] [get_bd_pins xup_or5_0/e]
  connect_bd_net -net xup_inv_1_y [get_bd_pins xup_and2_1/a] [get_bd_pins xup_and2_12/a] [get_bd_pins xup_and2_4/a] [get_bd_pins xup_and2_5/a] [get_bd_pins xup_and2_7/a] [get_bd_pins xup_inv_1/y] [get_bd_pins xup_or3_0/a]
  connect_bd_net -net xup_inv_2_y [get_bd_pins xup_and2_10/b] [get_bd_pins xup_and2_13/b] [get_bd_pins xup_and2_2/a] [get_bd_pins xup_and2_9/a] [get_bd_pins xup_and3_0/b] [get_bd_pins xup_inv_2/y] [get_bd_pins xup_or3_1/b]
  connect_bd_net -net xup_inv_3_y [get_bd_pins xup_and2_1/b] [get_bd_pins xup_and2_11/b] [get_bd_pins xup_and2_14/b] [get_bd_pins xup_and2_2/b] [get_bd_pins xup_and2_4/b] [get_bd_pins xup_and2_6/b] [get_bd_pins xup_and2_7/b] [get_bd_pins xup_and2_8/b] [get_bd_pins xup_and2_9/b] [get_bd_pins xup_inv_3/y]
  connect_bd_net -net xup_or2_0_y [get_bd_ports y_4] [get_bd_pins xup_or2_0/y]
  connect_bd_net -net xup_or3_0_y [get_bd_ports y_1] [get_bd_pins xup_or3_0/y]
  connect_bd_net -net xup_or3_1_y [get_bd_ports y_2] [get_bd_pins xup_or3_1/y]
  connect_bd_net -net xup_or4_0_y [get_bd_ports y_0] [get_bd_pins xup_or4_0/y]
  connect_bd_net -net xup_or4_1_y [get_bd_ports y_5] [get_bd_pins xup_or4_1/y]
  connect_bd_net -net xup_or4_2_y [get_bd_ports y_6] [get_bd_pins xup_or4_2/y]
  connect_bd_net -net xup_or5_0_y [get_bd_ports y_3] [get_bd_pins xup_or5_0/y]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


