data remove storage enchantment-continuum:tmp "bonus_draw"."charged"
execute on origin if score @s enchantment-continuum_bow_charge matches 30.. run data modify storage enchantment-continuum:tmp "bonus_draw"."charged" set value {}
execute on origin if entity @s[type=!minecraft:player] run data modify storage enchantment-continuum:tmp "bonus_draw"."charged" set value {}
execute if data storage enchantment-continuum:tmp "bonus_draw"."charged" run tag @s add enchantment-continuum_bonus_draw