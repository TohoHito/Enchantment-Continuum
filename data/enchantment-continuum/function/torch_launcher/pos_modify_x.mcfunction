execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:tmp "torch_launcher"."arrow_pos"."x"
scoreboard players remove @s enchantment-continuum_tmp3 1 
execute store result storage enchantment-continuum:tmp "torch_launcher"."arrow_pos"."x" double 1 run scoreboard players get @s enchantment-continuum_tmp3
execute if block ~-1 ~ ~ #minecraft:air run tp @s ~-1 ~ ~