execute store result score @s enchantment-continuum_tmp3 if entity @e[type=minecraft:marker,tag=enchantment-continuum_pollution_curse_wart_marker,distance=..35]
execute store result score @s enchantment-continuum_tmp2 if entity @e[type=minecraft:marker,tag=enchantment-continuum_pollution_curse_wart_marker,distance=..7]
execute if predicate {"type":"minecraft:random_chance","chance":0.2} if score @s enchantment-continuum_tmp3 matches ..12 if score @s enchantment-continuum_tmp2 matches ..5 run function enchantment-continuum:pollution_curse/warts/grow
execute if predicate {"type":"minecraft:random_chance","chance":0.2} if score @s enchantment-continuum_tmp3 matches ..12 run function enchantment-continuum:pollution_curse/warts/grow
execute if predicate {"type":"minecraft:random_chance","chance":0.2} if score @s enchantment-continuum_tmp3 matches ..12 if score @s enchantment-continuum_tmp2 matches 6.. run function enchantment-continuum:pollution_curse/warts/metastasis
execute if predicate {"type":"minecraft:random_chance","chance":0.1} if score @s enchantment-continuum_tmp3 matches ..12 run function enchantment-continuum:pollution_curse/warts/metastasis
execute store result score @s enchantment-continuum_tmp2 if entity @e[type=minecraft:marker,tag=enchantment-continuum_pollution_curse_wart_marker,distance=..5]
execute if predicate {"type":"minecraft:random_chance","chance":0.05} run function enchantment-continuum:pollution_curse/warts/regenerate
execute if predicate {"type":"minecraft:random_chance","chance":0.1} if score @s enchantment-continuum_tmp2 matches ..2 run function enchantment-continuum:pollution_curse/warts/natural_die
execute if predicate {"type":"minecraft:random_chance","chance":0.01} run function enchantment-continuum:pollution_curse/warts/natural_die

execute store result score @s enchantment-continuum_tmp3 if entity @e[type=minecraft:marker,tag=enchantment-continuum_pollution_curse_grower_marker,distance=..35]
execute if score @s enchantment-continuum_tmp3 matches ..10 if predicate {"type":"minecraft:random_chance","chance":0.1} run function enchantment-continuum:pollution_curse/grower/generate_manager