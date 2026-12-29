set src [file normalize [file dirname [info script]]]
open_project -reset aes_hls
set_top aes_pipe
add_files $src/aes_pipe.cpp
add_files -tb $src/tb.cpp
open_solution -reset sol -flow_target vivado
set_part xc7z020clg400-1
create_clock -period 20
csim_design
csynth_design
exit
