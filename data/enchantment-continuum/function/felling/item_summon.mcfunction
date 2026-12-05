$scoreboard players set @s enchantment-continuum_tmp3 $(has_tool)
$execute if score @s enchantment-continuum_tmp3 matches 1 run loot spawn ~ ~ ~ mine ~ ~ ~ $(id)[minecraft:enchantments=$(enchantments),minecraft:tool=$(tool)]
$execute if score @s enchantment-continuum_tmp3 matches 0 run loot spawn ~ ~ ~ mine ~ ~ ~ $(id)[minecraft:enchantments=$(enchantments)]
execute positioned ~-0.25 ~-0.25 ~-0.25 run tag @e[type=minecraft:item,dx=1.5,dy=1.5,dz=1.5,nbt={"Age":0s}] add enchantment-continuum_felling_item