scoreboard players remove @s enchantment-continuum_steam_engine 1
execute if entity @s[scores={enchantment-continuum_steam_engine=..0}] run function enchantment-continuum:steam_engine/reset
execute if entity @s[tag=enchantment-continuum_steam_engine,predicate=!enchantment-continuum:steam_engine/equipping] run function enchantment-continuum:steam_engine/reset
execute if entity @s[tag=enchantment-continuum_steam_engine,predicate=enchantment-continuum:generic/is_in_water] run function enchantment-continuum:steam_engine/reset