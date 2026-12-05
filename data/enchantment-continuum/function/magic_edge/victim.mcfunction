execute unless score @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown matches 1.. run function enchantment-continuum:magic_edge/victim_macro with storage enchantment-continuum:tmp "magic_edge"
particle minecraft:instant_effect{color:[0.66274509,0.39607843,0.41568627],power:3} ~ ~1 ~ 0.25 0.25 0.25 1 10 force
particle minecraft:instant_effect{color:[0.66274509,0.39607843,0.41568627],power:3} ~ ~1 ~ 0.25 0.25 0.25 1 20 normal
scoreboard players set @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown 10
execute if entity @s[tag=enchantment-continuum_wage,nbt={"Health":0f}] run function enchantment-continuum:wage/loot_table