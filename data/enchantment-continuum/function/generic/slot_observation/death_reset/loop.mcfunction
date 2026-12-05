function enchantment-continuum:generic/slot_observation/death_reset/death_reset_functions with storage enchantment-continuum:tmp "slot_observation"

execute \
    store result score @s enchantment-continuum_tmp2 \
    run data get storage enchantment-continuum:tmp "slot_observation"."count"
scoreboard players add @s enchantment-continuum_tmp2 1
execute \
    store result storage enchantment-continuum:tmp "slot_observation"."count" int 1 \
    run scoreboard players get @s enchantment-continuum_tmp2
execute \
    store success score @s enchantment-continuum_tmp3 \
    run function enchantment-continuum:generic/slot_observation/death_reset/loop_end_check with storage enchantment-continuum:tmp "slot_observation"
execute \
    if score @s enchantment-continuum_tmp3 matches 1 \
    run function enchantment-continuum:generic/slot_observation/death_reset/loop with storage enchantment-continuum:tmp "slot_observation"