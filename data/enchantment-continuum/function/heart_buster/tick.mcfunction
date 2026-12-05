scoreboard players remove @s enchantment-continuum_heart_buster 1
execute if score @s enchantment-continuum_heart_buster matches ..0 run function enchantment-continuum:heart_buster/reset
execute if predicate {"type":"minecraft:random_chance","chance":0.2} run particle minecraft:effect{"color":[0.2,0,0]} ~ ~1 ~ 0.25 0.25 0.25 0 1 force