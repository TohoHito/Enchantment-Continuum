execute unless score @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown matches 1.. run function enchantment-continuum:sonic_edge/victim_macro with storage enchantment-continuum:tmp "sonic_edge"
particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 1 1 force
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~
scoreboard players set @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown 10
execute if entity @s[tag=enchantment-continuum_wage,nbt={"Health":0f}] run function enchantment-continuum:wage/loot_table