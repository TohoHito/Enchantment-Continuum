$execute \
    store result score @s enchantment-continuum_tmp3 \
    run data get storage enchantment-continuum:resource "evolve_exp_list"[$(level_minus_1)]
execute \
    if score @s enchantment-continuum_tmp2 matches 10.. \
    store result score @s enchantment-continuum_tmp3 \
    run data get storage enchantment-continuum:resource "evolve_exp_list"[9]