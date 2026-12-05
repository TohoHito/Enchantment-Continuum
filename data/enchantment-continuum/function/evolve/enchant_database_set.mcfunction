execute \
    store result score @s enchantment-continuum_tmp1 \
    store success score @s enchantment-continuum_tmp3 \
    run data get storage enchantment-continuum:data "evolve"."next_id"
execute \
    unless score @s enchantment-continuum_tmp3 matches 1 \
    run function enchantment-continuum:evolve/next_id_reset
execute \
    store result storage enchantment-continuum:tmp "evolve"."id" int 1 \
    run scoreboard players get @s enchantment-continuum_tmp1
scoreboard players add @s enchantment-continuum_tmp1 1
execute \
    store result storage enchantment-continuum:data "evolve"."next_id" int 1 \
    run scoreboard players get @s enchantment-continuum_tmp1

function enchantment-continuum:evolve/state_set/alive with storage enchantment-continuum:tmp "evolve"