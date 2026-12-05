execute if predicate {"type":"minecraft:random_chance","chance":0.25} run particle minecraft:electric_spark ~ ~1 ~ 0.25 0.25 0.25 0.1 1 normal
data modify storage enchantment-continuum:tmp "electric_aspect"."loop" set value 0
data modify storage enchantment-continuum:tmp "electric_aspect"."UUID" set from entity @s "UUID"
execute if entity @s[type=minecraft:player] run function enchantment-continuum:electric_aspect/player with storage enchantment-continuum:tmp "electric_aspect"
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:electric_aspect/non_player
tag @s remove enchantment-continuum_electric_aspect_damage