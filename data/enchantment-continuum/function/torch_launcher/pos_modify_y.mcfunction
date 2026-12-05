execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:tmp "torch_launcher"."arrow_pos"."y"
scoreboard players remove @s enchantment-continuum_tmp3 1 
execute store result storage enchantment-continuum:tmp "torch_launcher"."arrow_pos"."y" double 1 run scoreboard players get @s enchantment-continuum_tmp3