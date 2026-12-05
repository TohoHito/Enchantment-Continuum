scoreboard players set @s enchantment-continuum_tmp1 0
scoreboard players set @s enchantment-continuum_tmp2 20
execute if entity @s[type=minecraft:player] run function enchantment-continuum:electric_aspect/victim_loop_player
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:electric_aspect/victim_loop_non_player
tag @s add enchantment-continuum_electric_aspect