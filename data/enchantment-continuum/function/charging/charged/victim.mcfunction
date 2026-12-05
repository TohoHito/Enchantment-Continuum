function enchantment-continuum:charging/charged/victim_macro with storage enchantment-continuum:tmp "charging"
particle minecraft:electric_spark ~ ~1 ~ 0.25 0.25 0.25 1 30
playsound minecraft:item.trident.thunder player @a ~ ~ ~ 2
execute if entity @s[type=minecraft:creeper] run data modify entity @s "powered" set value true
scoreboard players set @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown 10
execute if entity @s[tag=enchantment-continuum_wage,nbt={"Health":0f}] run function enchantment-continuum:wage/loot_table