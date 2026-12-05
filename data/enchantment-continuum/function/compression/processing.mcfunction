summon minecraft:armor_stand ~ ~ ~ {"Invisible":true,Marker:true,Tags:["enchantment-continuum_compression_item_marker"]}
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_compression_item_marker] "equipment"."mainhand" set from entity @s "Item"
execute if items entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_compression_item_marker] weapon.mainhand #enchantment-continuum:compressable run tag @s add enchantment-continuum_compression_compressable
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_compression_item_marker]
execute if entity @s[tag=enchantment-continuum_compression_compressable] run function enchantment-continuum:compression/set_item_data