open_project Core_Lint
remove_file -type hdl
read_file -type verilog {../src/Core_top.v 
../src/CryptoAcc_Controller.v 
../src/CryptoAcc_Datapath.v 
../src/AES_core.v 
../src/AES_Controller.v 
../src/AES_Datapath.v 
../src/Reg_128.v 
../src/Reg_1.v 
../src/InvMixColumns.v 
../src/InvShiftRows.v 
../src/AddRoundKey.v 
../src/MixColumns.v 
../src/ShiftRows.v 
../src/SubBytes.v 
../src/sbox_rom.v 
../src/Key_scheduler.v 
../src/Key_Controller.v 
../src/Key_Datapath.v 
../src/KeyExpansion.v 
../src/Rcon.v 
../src/gbox.v 
../src/Key_ROM.v 
}

current_goal Design_Read -alltop

run_goal

current_goal lint/lint_rtl_enhanced -alltop

run_goal

write_report moresimple > ../logs/sg_Core_Lint.rpt

exit -save
