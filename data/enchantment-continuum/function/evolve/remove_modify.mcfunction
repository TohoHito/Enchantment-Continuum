summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_evolve_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_evolve_copy] weapon.mainhand from entity @s $(slot).$(index)
data remove entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_evolve_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_evolve_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_evolve_copy]