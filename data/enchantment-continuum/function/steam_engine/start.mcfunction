scoreboard players set @s enchantment-continuum_steam_engine 1200
clear @s[gamemode=!creative] #minecraft:furnace_minecart_fuel 1
particle flame ~ ~1 ~ 0.25 0.25 0.25 0 20
playsound item.firecharge.use player @a ~ ~ ~ 1 1
attribute @s minecraft:movement_speed modifier add enchantment-continuum:steam_engine 1.5 add_multiplied_base
attribute @s minecraft:jump_strength modifier add enchantment-continuum:steam_engine 0.2 add_value
attribute @s minecraft:step_height modifier add enchantment-continuum:steam_engine 0.4 add_value
attribute @s minecraft:safe_fall_distance modifier add enchantment-continuum:steam_engine 3 add_value
attribute @s minecraft:fall_damage_multiplier modifier add enchantment-continuum:steam_engine -0.3 add_multiplied_base
tag @s add enchantment-continuum_steam_engine