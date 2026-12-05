$execute \
    store result score @s enchantment-continuum_tmp2 \
    run data get storage enchantment-continuum:data "evolve"."state"."$(id)"."alive"
execute \
    unless score @s enchantment-continuum_tmp2 matches 1 \
    as @n[tag=enchantment-continuum_slot_observation_evolve,type=minecraft:armor_stand] \
    run function enchantment-continuum:evolve/level_reset with storage enchantment-continuum:tmp "evolve"