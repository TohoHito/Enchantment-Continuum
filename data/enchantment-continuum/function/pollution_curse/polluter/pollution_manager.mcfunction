summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_pollution_curse_polluter_armor_stand"]}
data modify storage enchantment-continuum:tmp "pollution_curse"."range" set value 20
execute store result score @s enchantment-continuum_tmp1 run data get entity @s "Pos"[1]
scoreboard players add @s enchantment-continuum_tmp1 20
execute store result storage enchantment-continuum:tmp "pollution_curse"."height" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute as @n[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_polluter_armor_stand] at @s run function enchantment-continuum:pollution_curse/spreadplayers with storage enchantment-continuum:tmp "pollution_curse"
execute as @n[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_polluter_armor_stand] at @s run function enchantment-continuum:pollution_curse/polluter/set_biome_core
tp @s @n[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_polluter_armor_stand]
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_polluter_armor_stand]
execute if predicate {"type":"minecraft:random_chance","chance":0.4} run kill @s