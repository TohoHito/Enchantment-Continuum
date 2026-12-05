data remove entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"
data modify storage enchantment-continuum:tmp "empty" set value {}
execute \
    store success score @s enchantment-continuum_tmp1 \
    run data modify storage enchantment-continuum:tmp "empty" set from entity @s "equipment"."mainhand"."components"."minecraft:custom_data"
execute \
     if score @s enchantment-continuum_tmp1 matches 0 \
     run data remove entity @s "equipment"."mainhand"."components"."minecraft:custom_data"
scoreboard players reset @s enchantment-continuum_tmp1
data remove storage enchantment-continuum:tmp "empty"