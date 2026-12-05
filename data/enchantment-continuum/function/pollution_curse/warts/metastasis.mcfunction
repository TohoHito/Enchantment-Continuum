summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_pollution_curse_wart_grow"],"Marker":true,"Invisible":true}
execute store result score @s enchantment-continuum_tmp1 run data get entity @s "Pos"[1]
scoreboard players add @s enchantment-continuum_tmp1 30
execute store result storage enchantment-continuum:tmp "pollution_curse"."height" int 1 run scoreboard players get @s enchantment-continuum_tmp1
data modify storage enchantment-continuum:tmp "pollution_curse"."range" set value 30
execute as @n[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_wart_grow] at @s run function enchantment-continuum:pollution_curse/spreadplayers with storage enchantment-continuum:tmp "pollution_curse"
execute as @n[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_wart_grow] at @s if predicate {"type":"minecraft:location_check","predicate":{"biomes":"enchantment-continuum:polluted"}} run function enchantment-continuum:pollution_curse/warts/generate
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_pollution_curse_wart_grow]