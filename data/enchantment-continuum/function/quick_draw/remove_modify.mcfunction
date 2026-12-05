summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_quick_draw_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] weapon.mainhand from entity @s $(slot).$(index)
data remove entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."quick_draw"
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy]