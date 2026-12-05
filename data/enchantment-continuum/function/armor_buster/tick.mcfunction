scoreboard players remove @s enchantment-continuum_armor_buster 1
execute unless score @s enchantment-continuum_armor_buster matches 1.. run function enchantment-continuum:armor_buster/reset
execute if predicate {"type":"minecraft:random_chance","chance":0.2} run particle minecraft:effect{"color":[0.7,0.7,0.7]} ~ ~1 ~ 0.25 0.25 0.25 0 1 force