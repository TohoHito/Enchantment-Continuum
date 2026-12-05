summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_ender_quiver_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] weapon.mainhand from entity @s $(slot).$(index)
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver" set value {}
execute if data storage enchantment-continuum:data "ender_quiver"."next_id" run data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"."id" set from storage enchantment-continuum:data "ender_quiver"."next_id"
execute unless data storage enchantment-continuum:data "ender_quiver"."next_id" run data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"."id" set value 0
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy]
function enchantment-continuum:ender_quiver/set_next_id