$execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:player_data "$(UUID)"."ore_eater"."count"
scoreboard players add @s enchantment-continuum_tmp1 1
execute store result score @s enchantment-continuum_tmp2 run data get entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:ore_eater"
scoreboard players set @s enchantment-continuum_tmp3 8
scoreboard players operation @s enchantment-continuum_tmp3 /= @s enchantment-continuum_tmp2
execute if score @s enchantment-continuum_tmp1 >= @s enchantment-continuum_tmp3 run function enchantment-continuum:ore_eater/apply_tag
$execute store result storage enchantment-continuum:player_data "$(UUID)"."ore_eater"."count" int 1 run scoreboard players get @s enchantment-continuum_tmp1