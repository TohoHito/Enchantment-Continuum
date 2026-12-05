execute store result score @s enchantment-continuum_tmp1 run time of enchantment-continuum:gametime query time
execute if entity @s[type=minecraft:player] run data modify storage enchantment-continuum:tmp "charging"."attacker"."UUID" set from entity @s "UUID"
tag @s add enchantment-continuum_electric_aspect
execute store result storage enchantment-continuum:tmp "charging"."attacker"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:charging/non_player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
execute if entity @s[type=minecraft:player] run function enchantment-continuum:charging/player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
scoreboard players add @s enchantment-continuum_tmp1 2
execute store result storage enchantment-continuum:tmp "charging"."attacker"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:charging/non_player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
execute if entity @s[type=minecraft:player] run function enchantment-continuum:charging/player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
scoreboard players add @s enchantment-continuum_tmp1 2
execute store result storage enchantment-continuum:tmp "charging"."attacker"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:charging/non_player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
execute if entity @s[type=minecraft:player] run function enchantment-continuum:charging/player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
scoreboard players add @s enchantment-continuum_tmp1 2
execute store result storage enchantment-continuum:tmp "charging"."attacker"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:charging/non_player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
execute if entity @s[type=minecraft:player] run function enchantment-continuum:charging/player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
scoreboard players add @s enchantment-continuum_tmp1 2
execute store result storage enchantment-continuum:tmp "charging"."attacker"."time" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:charging/non_player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
execute if entity @s[type=minecraft:player] run function enchantment-continuum:charging/player_attacker_macro with storage enchantment-continuum:tmp "charging"."attacker"
