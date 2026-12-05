data remove storage enchantment-continuum:tmp "verocity"."charged"
execute on origin if score @s enchantment-continuum_bow_charge matches 20.. run data modify storage enchantment-continuum:tmp "verocity"."charged" set value {}
execute on origin if entity @s[type=!minecraft:player] run data modify storage enchantment-continuum:tmp "verocity"."charged" set value {}
execute if data storage enchantment-continuum:tmp "verocity"."charged" run tag @s add enchantment-continuum_verocity