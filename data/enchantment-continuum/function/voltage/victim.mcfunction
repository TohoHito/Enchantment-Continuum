execute store result score @s enchantment-continuum_tmp1 run time of enchantment-continuum:gametime query time
scoreboard players add @s enchantment-continuum_tmp1 30
data modify storage enchantment-continuum:tmp "voltage"."UUID" set from entity @s "UUID"
execute store result storage enchantment-continuum:tmp "voltage"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute if entity @s[type=minecraft:player] run function enchantment-continuum:voltage/victim_player_macro with storage enchantment-continuum:tmp "voltage"
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:voltage/victim_non_player_macro with storage enchantment-continuum:tmp "voltage"
scoreboard players add @s enchantment-continuum_tmp1 10
execute store result storage enchantment-continuum:tmp "voltage"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute if entity @s[type=minecraft:player] run function enchantment-continuum:voltage/victim_player_macro with storage enchantment-continuum:tmp "voltage"
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:voltage/victim_non_player_macro with storage enchantment-continuum:tmp "voltage"
tag @s add enchantment-continuum_electric_aspect