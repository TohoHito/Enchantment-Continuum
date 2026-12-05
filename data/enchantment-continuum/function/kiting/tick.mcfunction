tag @s add enchantment-continuum_attribute_set
tag @s add enchantment-continuum_kiting
execute if data entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:kiting" store result score @s enchantment-continuum_tmp1 run data get entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:kiting"
execute if data entity @s "equipment"."mainhand"."components"."minecraft:enchantments"."enchantment-continuum:kiting" store result score @s enchantment-continuum_tmp1 run data get entity @s "equipment"."mainhand"."components"."minecraft:enchantments"."enchantment-continuum:kiting"
execute if data entity @s "equipment"."offhand"."components"."minecraft:enchantments"."enchantment-continuum:kiting" store result score @s enchantment-continuum_tmp1 run data get entity @s "equipment"."offhand"."components"."minecraft:enchantments"."enchantment-continuum:kiting"
execute store result storage enchantment-continuum:tmp "kiting"."amount" float 0.2 run scoreboard players get @s enchantment-continuum_tmp1
function enchantment-continuum:kiting/set with storage enchantment-continuum:tmp "kiting"
attribute @s minecraft:step_height modifier add enchantment-continuum:kiting 0.4 add_value