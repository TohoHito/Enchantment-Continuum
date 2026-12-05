scoreboard players add @s enchantment-continuum_tmp1 1
execute store result score @s enchantment-continuum_tmp3 if block ~ ~ ~ minecraft:nether_wart_block
execute if score @s enchantment-continuum_tmp3 matches 0 run return 1
setblock ~ ~ ~ minecraft:air destroy
execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:resource "pollution_curse_grower_max_length"
execute if score @s enchantment-continuum_tmp1 >= @s enchantment-continuum_tmp3 run return fail
execute positioned ~ ~-1 ~ run return run function enchantment-continuum:pollution_curse/grower/die_loop