scoreboard players set @s enchantment-continuum_heart_buster 300
scoreboard players set @s enchantment-continuum_tmp1 0
execute if function enchantment-continuum:heart_buster/attribute_check store result score @s enchantment-continuum_tmp1 run attribute @s minecraft:max_health modifier value get enchantment-continuum:heart_buster
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "heart_buster"."level" 2
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result storage enchantment-continuum:tmp "heart_buster"."attribute" int 1 run scoreboard players get @s enchantment-continuum_tmp1
attribute @s minecraft:max_health modifier remove enchantment-continuum:heart_buster
function enchantment-continuum:heart_buster/set_attribute with storage enchantment-continuum:tmp "heart_buster"