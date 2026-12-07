gds read ../out/gds/tt_um_zerva_comparator_7t.gds
load tt_um_zerva_comparator_7t
select top cell
extract do local
extract do capacitance
extract do coupling
extract do adjust
extract all
ext2spice lvs
ext2spice hierarchy off
ext2spice subcircuit top on
ext2spice cthresh 0
ext2spice -o tt_um_zerva_comparator_7t_pex.spice
quit -noprompt
