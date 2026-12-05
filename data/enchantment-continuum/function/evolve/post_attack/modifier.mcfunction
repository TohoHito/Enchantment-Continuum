execute store result score @s enchantment-continuum_tmp1 run data get entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."exp"
scoreboard players add @s enchantment-continuum_tmp1 1
execute \
    store result entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."exp" int 1 \
    run scoreboard players get @s enchantment-continuum_tmp1
execute \
    store result score @s enchantment-continuum_tmp2 \
    run data get entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."level"
scoreboard players remove @s enchantment-continuum_tmp2 1
execute store result storage enchantment-continuum:tmp "evolve"."level_minus_1" int 1 run scoreboard players get @s enchantment-continuum_tmp2
function enchantment-continuum:evolve/post_attack/get_max_exp with storage enchantment-continuum:tmp "evolve"
execute \
    if score @s enchantment-continuum_tmp1 >= @s enchantment-continuum_tmp3 \
    run function enchantment-continuum:evolve/post_attack/level_up