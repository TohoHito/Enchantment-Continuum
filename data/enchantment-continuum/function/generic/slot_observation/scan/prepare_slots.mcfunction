summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_slot_observation_set_slots"],"Invisible":true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_slot_observation_set_slots] weapon.mainhand from entity @s $(slot).$(index)
data modify storage enchantment-continuum:tmp "slot_observation"."item" set from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_slot_observation_set_slots] "equipment"."mainhand"
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_slot_observation_set_slots]
function enchantment-continuum:generic/slot_observation/scan/set_slots with storage enchantment-continuum:tmp "slot_observation"