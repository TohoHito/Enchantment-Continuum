execute store result score @s enchantment-continuum_tmp1 run random value 0..42
execute if score @s enchantment-continuum_tmp1 matches 0..8 run function enchantment-continuum:infection_curse/inventory_infection/hotbar
execute if score @s[tag=!returned] enchantment-continuum_tmp1 matches 9..35 run function enchantment-continuum:infection_curse/inventory_infection/inventory
execute if score @s[tag=!returned] enchantment-continuum_tmp1 matches 36 run function enchantment-continuum:infection_curse/inventory_infection/head
execute if score @s[tag=!returned] enchantment-continuum_tmp1 matches 37 run function enchantment-continuum:infection_curse/inventory_infection/chest
execute if score @s[tag=!returned] enchantment-continuum_tmp1 matches 38 run function enchantment-continuum:infection_curse/inventory_infection/legs
execute if score @s[tag=!returned] enchantment-continuum_tmp1 matches 39 run function enchantment-continuum:infection_curse/inventory_infection/feet
execute if score @s[tag=!returned] enchantment-continuum_tmp1 matches 40 run function enchantment-continuum:infection_curse/inventory_infection/offhand
execute if score @s[tag=!returned,type=!minecraft:player] enchantment-continuum_tmp1 matches 41 run function enchantment-continuum:infection_curse/inventory_infection/mainhand_non_player
execute if score @s[tag=!returned] enchantment-continuum_tmp1 matches 42 run function enchantment-continuum:infection_curse/inventory_infection/body
tag @s remove returned