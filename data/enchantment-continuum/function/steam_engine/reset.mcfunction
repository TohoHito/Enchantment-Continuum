scoreboard players reset @s enchantment-continuum_steam_engine
particle smoke ~ ~1 ~ 0.25 0.25 0.25 0 20
playsound block.fire.extinguish player @a ~ ~ ~ 1 1
attribute @s minecraft:movement_speed modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:jump_strength modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:step_height modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:safe_fall_distance modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:fall_damage_multiplier modifier remove enchantment-continuum:steam_engine
tag @s remove enchantment-continuum_steam_engine