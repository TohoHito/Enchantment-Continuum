$item modify entity @s $(slot).$(index) {"type":"set_components","components":{"minecraft:damage":$(damage)}}
summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Invisible":true,"Tags":["enchantment-continuum_self_regeneration_armor_stand"]}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_armor_stand] weapon.mainhand from entity @s $(slot).$(index)
$data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_armor_stand] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."self_regeneration"."last_repair" set value $(time)
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_armor_stand] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_armor_stand]