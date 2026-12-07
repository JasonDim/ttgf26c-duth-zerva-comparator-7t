gds read ../out/gds/tt_um_zerva_comparator_7t.gds
load tt_um_zerva_comparator_7t
select top cell

extract do local
extract all
ext2spice lvs
ext2spice hierarchy off
ext2spice subcircuit top on
ext2spice -o layout_lvs.spice
quit -noprompt
