$item modify entity @s $(slot).$(index) {"type":"set_components","components":{"minecraft:attack_range":{"hitbox_margin":0,"max_creative_reach":6.5,"max_reach":4.5,"min_creative_reach":2,"min_reach":2,mob_factor:0.5}}}
summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_glaive_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy] weapon.mainhand from entity @s $(slot).$(index)
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."glaive" set value {}
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_glaive_copy]