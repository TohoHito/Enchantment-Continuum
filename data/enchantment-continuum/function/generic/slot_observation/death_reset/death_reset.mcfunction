data modify storage enchantment-continuum:tmp "slot_observation"."UUID" set from entity @s "UUID"
scoreboard players set @s enchantment-continuum_tmp1 0
scoreboard players set @s enchantment-continuum_tmp2 0
scoreboard players set @s enchantment-continuum_tmp3 0
data modify storage enchantment-continuum:tmp "slot_observation"."count" set value 0
function enchantment-continuum:generic/slot_observation/death_reset/loop with storage enchantment-continuum:tmp "slot_observation"
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_slot_observation_evolve]
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_slot_observation_set_slots]