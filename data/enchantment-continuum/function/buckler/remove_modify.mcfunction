summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_buckler_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_buckler_copy] weapon.mainhand from entity @s $(slot).$(index)
data remove entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_buckler_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."buckler"
data remove entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_buckler_copy] "equipment"."mainhand"."components"."minecraft:blocks_attacks"
data remove entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_buckler_copy] "equipment"."mainhand"."components"."minecraft:use_effects"
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_buckler_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_buckler_copy]