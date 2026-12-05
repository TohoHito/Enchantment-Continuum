execute \
    store result score @s enchantment-continuum_tmp2 \
    run data get entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."level"
scoreboard players add @s enchantment-continuum_tmp2 1
execute if score @s enchantment-continuum_tmp2 matches 11.. run return fail
execute \
    store result entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."level" int 1 \
    run scoreboard players get @s enchantment-continuum_tmp2
data modify entity @s "equipment"."mainhand"."components"."minecraft:enchantments"."enchantment-continuum:evolve" set from entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."level"
item modify entity @s weapon.mainhand enchantment-continuum:evolve/exp_reset
playsound minecraft:entity.player.levelup master @a ~ ~1 ~ 1 1
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 1 0.5 0.3 20 force @a