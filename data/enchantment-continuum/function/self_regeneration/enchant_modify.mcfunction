summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_self_regeneration_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_copy] weapon.mainhand from entity @s $(slot).$(index)
execute store result entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."self_regeneration"."last_repair" int 1 run time query gametime
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_self_regeneration_copy]