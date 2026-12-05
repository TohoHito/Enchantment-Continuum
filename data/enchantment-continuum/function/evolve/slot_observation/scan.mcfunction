data modify storage enchantment-continuum:tmp "slot_observation"."flag1" set value 1
summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_slot_observation_evolve"],"Marker":true,"Invisible":true}
$item replace entity @n[tag=enchantment-continuum_slot_observation_evolve,type=minecraft:armor_stand] weapon.mainhand from entity @s $(slot).$(index)
data modify storage enchantment-continuum:tmp "evolve"."id" set from entity @n[tag=enchantment-continuum_slot_observation_evolve,type=minecraft:armor_stand] "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."id"
data modify storage enchantment-continuum:tmp "evolve"."UUID" set from entity @s "UUID"
function enchantment-continuum:evolve/slot_observation/owning_id_set with storage enchantment-continuum:tmp "evolve"
function enchantment-continuum:evolve/slot_observation/scan_alive_check with storage enchantment-continuum:tmp "evolve"
$item replace entity @s $(slot).$(index) from entity @n[tag=enchantment-continuum_slot_observation_evolve,type=minecraft:armor_stand] weapon.mainhand
kill @e[tag=enchantment-continuum_slot_observation_evolve,type=minecraft:armor_stand]