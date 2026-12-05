scoreboard players reset @s enchantment-continuum_ice_time
scoreboard players reset @s enchantment-continuum_ice_damage_time
scoreboard players reset @s enchantment-continuum_death_detect
scoreboard players reset @s enchantment-continuum_steam_engine
scoreboard players reset @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown
scoreboard players reset @s enchantment-continuum_smash
attribute @s minecraft:movement_speed modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:jump_strength modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:step_height modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:safe_fall_distance modifier remove enchantment-continuum:steam_engine
attribute @s minecraft:fall_damage_multiplier modifier remove enchantment-continuum:steam_engine
tag @s remove enchantment-continuum_steam_engine
tag @s remove enchantment-continuum_air_leap_can_jump
tag @s remove enchantment-continuum_air_leap_cooldown
tag @s remove enchantment-continuum_catapult_cooldown
tag @s remove enchantment-continuum_smash
tag @s remove enchantment-continuum_electric_aspect
function enchantment-continuum:burst/shot_stop
function enchantment-continuum:generic/death_reset_player_data with entity @s
function enchantment-continuum:armor_buster/reset
function enchantment-continuum:heart_buster/reset
execute if entity @s[tag=enchantment-continuum_slot_observation] run function enchantment-continuum:generic/slot_observation/death_reset/death_reset
execute if entity @s[tag=enchantment-continuum_sacrifice_tick] run advancement grant @s only enchantment-continuum:enchantment-continuum/sacrifice