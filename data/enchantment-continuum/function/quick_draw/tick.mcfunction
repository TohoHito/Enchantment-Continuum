execute if entity @s[tag=!enchantment-continuum_quick_draw_selected] run tag @s add enchantment-continuum_quick_draw_setting_attribute
execute store result score @s enchantment-continuum_tmp1 run data get entity @s "SelectedItem"."components"."minecraft:custom_data"."enchantment-continuum"."quick_draw"."id"
execute unless score @s enchantment-continuum_quick_draw_selected_id = @s enchantment-continuum_tmp1 run tag @s add enchantment-continuum_quick_draw_setting_attribute
execute if score @s enchantment-continuum_quick_draw_cooldown matches 1.. run tag @s remove enchantment-continuum_quick_draw_setting_attribute
execute if entity @s[tag=enchantment-continuum_quick_draw_setting_attribute] run function enchantment-continuum:quick_draw/attribute_set
execute store result score @s enchantment-continuum_quick_draw_selected_id run data get entity @s "SelectedItem"."components"."minecraft:custom_data"."enchantment-continuum"."quick_draw"."id"
tag @s remove enchantment-continuum_quick_draw_setting_attribute
tag @s add enchantment-continuum_quick_draw_selected
tag @s add enchantment-continuum_attribute_set