execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:data "ender_quiver"."next_id"
scoreboard players add @s enchantment-continuum_tmp1 1
execute store result storage enchantment-continuum:data "ender_quiver"."next_id" int 1 run scoreboard players get @s enchantment-continuum_tmp1