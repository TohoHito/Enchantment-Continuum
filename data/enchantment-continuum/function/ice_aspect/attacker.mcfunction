execute if data entity @s equipment.mainhand store result score @s enchantment-continuum_tmp1 run data get entity @s equipment.mainhand.components.minecraft:enchantments.enchantment-continuum:ice_aspect 40
execute if data entity @s SelectedItem store result score @s enchantment-continuum_tmp1 run data get entity @s SelectedItem.components.minecraft:enchantments.enchantment-continuum:ice_aspect 40
scoreboard players add @s enchantment-continuum_tmp1 40
execute store result storage enchantment-continuum:tmp ice_aspect.set_time short 1 run scoreboard players get @s enchantment-continuum_tmp1