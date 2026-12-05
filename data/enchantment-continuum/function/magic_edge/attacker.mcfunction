scoreboard players set @s enchantment-continuum_tmp1 0
execute if data entity @s "SelectedItem" store result score @s enchantment-continuum_tmp1 run data get entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:magic_edge" 4
execute if data entity @s "equipment"."mainhand" store result score @s enchantment-continuum_tmp1 run data get entity @s "equipment"."mainhand"."components"."minecraft:enchantments"."enchantment-continuum:magic_edge" 4
scoreboard players add @s enchantment-continuum_tmp1 4
execute store result storage enchantment-continuum:tmp "magic_edge"."damage" float 0.1 run scoreboard players get @s enchantment-continuum_tmp1
data modify storage enchantment-continuum:tmp "magic_edge"."UUID" set from entity @s "UUID"