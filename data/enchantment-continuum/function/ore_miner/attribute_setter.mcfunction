$execute store result score @s enchantment-continuum_tmp1 run data get entity @s $(Path)."components"."minecraft:enchantments"."enchantment-continuum:ore_miner"
scoreboard players operation @s enchantment-continuum_tmp1 *= @s enchantment-continuum_tmp1
scoreboard players add @s enchantment-continuum_tmp1 1
execute store result storage enchantment-continuum:tmp "ore_miner"."attribute_setter" int 10 run scoreboard players get @s enchantment-continuum_tmp1 
function enchantment-continuum:ore_miner/attribute_setter_2 with storage enchantment-continuum:tmp "ore_miner"