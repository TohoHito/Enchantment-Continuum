tag @s remove enchantment-continuum_ender_escape_loop
scoreboard players add @s enchantment-continuum_tmp1 1
$spreadplayers ~ ~ 0 $(level) under $(max) false @s
$execute at @s unless predicate {"type":"minecraft:location_check","predicate":{"position":{"y":{"min":$(min)}}}} run tag @s add enchantment-continuum_ender_escape_loop
execute if score @s enchantment-continuum_tmp2 <= @s enchantment-continuum_tmp1 run tag @s add enchantment-continuum_ender_escape_loop_break
execute if entity @s[tag=enchantment-continuum_ender_escape_loop_break] run function enchantment-continuum:ender_escape/loop_break
execute if entity @s[tag=enchantment-continuum_ender_escape_loop] run function enchantment-continuum:ender_escape/teleport with storage enchantment-continuum:tmp "ender_escape"