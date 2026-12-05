scoreboard players set @s enchantment-continuum_tmp1 4
execute if data entity @s "SelectedItem" store result score @s enchantment-continuum_tmp1 run data get entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:smash" 4
execute if data entity @s "equipment"."mainhand" store result score @s enchantment-continuum_tmp1 run data get entity @s "equipment"."mainhand"."components"."minecraft:enchantments"."enchantment-continuum:smash" 4
scoreboard players add @s enchantment-continuum_tmp1 4
execute store result storage enchantment-continuum:tmp "smash"."attack_tmp" int 1 run scoreboard players get @s enchantment-continuum_tmp1