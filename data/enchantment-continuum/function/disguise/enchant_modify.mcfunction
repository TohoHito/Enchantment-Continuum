$item modify entity @s $(slot).$(index) {"type":"set_components","components":{"minecraft:enchantment_glint_override":false,"minecraft:tooltip_display":{"hidden_components":["minecraft:enchantments"]}}}
summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_disguise_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_disguise_copy] weapon.mainhand from entity @s $(slot).$(index)
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_disguise_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."disguise" set value {}
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_disguise_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_disguise_copy]