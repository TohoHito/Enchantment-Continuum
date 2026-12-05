summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_quick_draw_copy"],Invisible:true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] weapon.mainhand from entity @s $(slot).$(index)
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."quick_draw" set value {}
execute if data storage enchantment-continuum:data "quick_draw"."next_id" run data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."quick_draw"."id" set from storage enchantment-continuum:data "quick_draw"."next_id"
execute unless data storage enchantment-continuum:data "quick_draw"."next_id" run data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."quick_draw"."id" set value 0
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_quick_draw_copy]
function enchantment-continuum:quick_draw/set_next_id