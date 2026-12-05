summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_smelting_touch_processor"],"Invisible":true}
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_smelting_touch_processor] "equipment"."mainhand" set from entity @s "Item"
item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_smelting_touch_processor] weapon.mainhand {"type":"minecraft:furnace_smelt"}
data modify entity @s "Item" set from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_smelting_touch_processor] "equipment"."mainhand"
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_smelting_touch_processor]