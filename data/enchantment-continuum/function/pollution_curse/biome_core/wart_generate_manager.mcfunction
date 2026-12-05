summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_pollution_curse_biome_core_armor_stand"]}
data modify storage enchantment-continuum:tmp "pollution_curse"."range" set value 25
execute store result score @s enchantment-continuum_tmp1 run data get entity @s "Pos"[1]
scoreboard players add @s enchantment-continuum_tmp1 25
execute store result storage enchantment-continuum:tmp "pollution_curse"."height" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute as @n[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_biome_core_armor_stand] at @s run function enchantment-continuum:pollution_curse/spreadplayers with storage enchantment-continuum:tmp "pollution_curse"
execute as @n[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_biome_core_armor_stand] at @s if predicate enchantment-continuum:pollution_curse/in_biome run function enchantment-continuum:pollution_curse/warts/generate
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_biome_core_armor_stand]