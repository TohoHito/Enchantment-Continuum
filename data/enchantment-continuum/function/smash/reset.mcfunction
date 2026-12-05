tag @s remove enchantment-continuum_smash
attribute @s minecraft:gravity modifier remove enchantment-continuum:smash
execute store result storage enchantment-continuum:tmp "smash"."damage" float 0.1 run scoreboard players get @s enchantment-continuum_smash
function enchantment-continuum:smash/damage with storage enchantment-continuum:tmp "smash"
scoreboard players reset @s enchantment-continuum_smash
particle minecraft:dust{"color":[0.2,0.2,0.2],scale:2} ~ ~ ~ 0.25 0.25 0.25 0 20