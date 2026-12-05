scoreboard players add @s enchantment-continuum_tmp1 1
execute if block ~ ~ ~ #enchantment-continuum:pollution_curse/not_grower_support run return fail
execute unless block ~ ~ ~ #enchantment-continuum:pollution_curse/not_grower_support unless block ~ ~ ~ minecraft:nether_wart_block run return 1
execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:resource "pollution_curse_grower_max_length"
execute if score @s enchantment-continuum_tmp1 >= @s enchantment-continuum_tmp3 run return fail
execute positioned ~ ~-1 ~ run return run function enchantment-continuum:pollution_curse/grower/grow_loop