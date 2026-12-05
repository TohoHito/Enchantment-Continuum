tag @s add enchantment-continuum_attribute_set
tag @s add enchantment-continuum_armor_buster
scoreboard players set @s enchantment-continuum_armor_buster 200
attribute @s minecraft:armor modifier remove enchantment-continuum:armor_buster
function enchantment-continuum:armor_buster/post_attack_macro with storage enchantment-continuum:tmp "armor_buster"