scoreboard players set @s enchantment-continuum_tmp1 0
execute if data entity @s "SelectedItem" store result score @s enchantment-continuum_tmp1 run data get entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:sonic_edge" 5
execute if data entity @s "equipment"."mainhand" store result score @s enchantment-continuum_tmp1 run data get entity @s "equipment"."mainhand"."components"."minecraft:enchantments"."enchantment-continuum:sonic_edge" 5
scoreboard players add @s enchantment-continuum_tmp1 5
execute store result storage enchantment-continuum:tmp "sonic_edge"."damage" float 0.1 run scoreboard players get @s enchantment-continuum_tmp1
data modify storage enchantment-continuum:tmp "sonic_edge"."UUID" set from entity @s "UUID"