scoreboard players add @s enchantment-continuum_tmp1 1
scoreboard players add @s enchantment-continuum_tmp2 10
execute store result score @s enchantment-continuum_tmp3 run time of enchantment-continuum:gametime query time
scoreboard players operation @s enchantment-continuum_tmp3 += @s enchantment-continuum_tmp2
execute store result storage enchantment-continuum:tmp "electric_aspect"."victim"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp3
data modify storage enchantment-continuum:tmp "electric_aspect"."victim"."UUID" set from entity @s "UUID"
function enchantment-continuum:electric_aspect/victim_loop_player_macro with storage enchantment-continuum:tmp "electric_aspect"."victim"
execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:tmp "electric_aspect"."level"
execute if score @s enchantment-continuum_tmp3 > @s enchantment-continuum_tmp1 run function enchantment-continuum:electric_aspect/victim_loop_player