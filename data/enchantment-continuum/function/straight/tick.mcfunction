scoreboard players remove @s enchantment-continuum_straight 1
particle minecraft:enchant ~ ~ ~ 0 0 0 1 3
data merge entity @s {"NoGravity":true}
execute if entity @s[scores={enchantment-continuum_straight=..0}] run function enchantment-continuum:straight/reset