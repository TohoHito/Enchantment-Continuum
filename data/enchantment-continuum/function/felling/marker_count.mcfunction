$execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."count"
scoreboard players add @s enchantment-continuum_tmp2 1
$execute store result storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."count" int 1 run scoreboard players get @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:resource "felling_limit"