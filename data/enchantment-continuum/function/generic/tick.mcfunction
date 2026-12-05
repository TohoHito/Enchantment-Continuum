execute as @a at @s run function enchantment-continuum:generic/player_tick
execute as @e[scores={enchantment-continuum_ice_time=1..}] at @s run function enchantment-continuum:ice_aspect/tick
execute as @e[type=#minecraft:arrows] at @s run function enchantment-continuum:generic/arrow_tick
execute as @e[scores={enchantment-continuum_steam_engine=1..}] at @s run function enchantment-continuum:steam_engine/tick
execute as @e[scores={enchantment-continuum_recovery_damage_count=1..}] at @s run function enchantment-continuum:recovery/tick
execute as @e[scores={enchantment-continuum_cooldown_of_damage_bypasses_cooldown=1..}] at @s run function enchantment-continuum:generic/bypasses_cooldown_scoreboard
execute as @e[scores={enchantment-continuum_quick_draw_cooldown=1..}] at @s run function enchantment-continuum:quick_draw/cooldown_tick
execute as @e[scores={enchantment-continuum_heart_buster=1..}] at @s run function enchantment-continuum:heart_buster/tick
execute as @e[predicate=enchantment-continuum:pollution_curse/in_biome] at @s run function enchantment-continuum:pollution_curse/polluted_biome_tick
execute if predicate {"type":"minecraft:random_chance","chance":0.0008333333} as @e[type=minecraft:marker,tag=enchantment-continuum_pollution_curse_wart_marker] at @s run function enchantment-continuum:pollution_curse/warts/random_tick
execute if predicate {"type":"minecraft:time_check","clock":"enchantment-continuum:gametime","value":0,"period":6000} run function enchantment-continuum:pollution_curse/random_manager
execute as @e[tag=enchantment-continuum_electric_aspect] at @s run function enchantment-continuum:electric_aspect/tick
execute if entity @e[type=minecraft:marker,tag=enchantment-continuum_felling_origin] run function enchantment-continuum:felling/tick
execute as @e[tag=enchantment-continuum_attribute_set] at @s run function enchantment-continuum:generic/attribute_remove
execute as @e[tag=enchantment-continuum_data_deleting] at @s run function enchantment-continuum:generic/data_delete
execute as @e[tag=enchantment-continuum_data_deleted] run function enchantment-continuum:generic/data_delete_complete
execute as @a[tag=enchantment-continuum_slot_observation] run function enchantment-continuum:generic/slot_observation/tick/tick with entity @s
execute as @e[tag=enchantment-continuum_tick_tags] run function enchantment-continuum:generic/tick_tags_remove