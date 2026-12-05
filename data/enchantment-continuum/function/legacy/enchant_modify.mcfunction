$item modify entity @s $(slot).$(index) {"type":"set_components","components":{"minecraft:blocks_attacks":{"bypassed_by":"#minecraft:bypasses_shield","damage_reductions":[{"base":0,"factor":0.5}],"item_damage":{"base":1,"factor":0,"threshold":0},"block_sound":"minecraft:entity.player.hurt","disabled_sound":"minecraft:item.shield.break"}}}
summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_legacy_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_legacy_copy] weapon.mainhand from entity @s $(slot).$(index)
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_legacy_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."legacy" set value {}
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_legacy_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_legacy_copy]