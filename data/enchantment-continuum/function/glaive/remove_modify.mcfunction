summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_glaive_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy] weapon.mainhand from entity @s $(slot).$(index)
data remove entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."glaive"
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy]
$item modify entity @s $(slot).$(index) {"type":"set_components","components":{"!minecraft:attack_range":{}}}