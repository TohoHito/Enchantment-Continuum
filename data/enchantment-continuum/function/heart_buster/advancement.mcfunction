advancement grant @s only enchantment-continuum:enchantment-continuum/heart_buster
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "heart_buster"."natural"
execute if score @s enchantment-continuum_tmp1 matches 0 run advancement grant @s only enchantment-continuum:enchantment-continuum/quack