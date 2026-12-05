tag @s add enchantment-continuum_self
$execute as @e[tag=!enchantment-continuum_self,distance=..$(level)] at @s run function enchantment-continuum:ender_escape/apply_attribute
tag @s remove enchantment-continuum_self
execute store result score @s enchantment-continuum_tmp1 run data get entity @s "Pos"[1]
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "ender_escape"."level"
scoreboard players operation @s enchantment-continuum_tmp2 += @s enchantment-continuum_tmp1
execute store result storage enchantment-continuum:tmp "ender_escape"."max" int 1 run scoreboard players get @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "ender_escape"."level"
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result storage enchantment-continuum:tmp "ender_escape"."min" int 1 run scoreboard players get @s enchantment-continuum_tmp1
scoreboard players set @s enchantment-continuum_tmp1 0
function enchantment-continuum:ender_escape/attempt_time_set with storage enchantment-continuum:resource
function enchantment-continuum:ender_escape/teleport with storage enchantment-continuum:tmp "ender_escape"