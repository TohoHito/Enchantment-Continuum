summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_ender_quiver_remove_arrow_tags"],"Marker":true,"Invisible":true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_remove_arrow_tags] weapon.mainhand from entity @s $(slot).$(index)
execute as @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_remove_arrow_tags] at @s run function enchantment-continuum:ender_quiver/item_drop_recovery/remove_arrow_tags_armor_stand
$item replace entity @s $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_remove_arrow_tags] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_remove_arrow_tags]