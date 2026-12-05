say disc
data modify storage enchantment-continuum:tmp "ender_quiver"."id" set from entity @s "equipment"."mainhand"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"."id"
data modify storage enchantment-continuum:tmp "ender_quiver"."hand" set value "offhand"
function enchantment-continuum:ender_quiver/disc_to_bows with storage enchantment-continuum:tmp "ender_quiver"
data remove entity @s "equipment"."offhand"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"
execute \
    if data entity @s equipment.mainhand.components."minecraft:enchantments" \
    run data modify entity @s "equipment"."offhand"."components"."minecraft:enchantments" set from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] "equipment"."mainhand"."components"."minecraft:enchantments"
execute \
    unless data entity @s equipment.mainhand.components."minecraft:enchantments" \
    run data remove entity @s "equipment"."offhand"."components"."minecraft:enchantments"
$item replace entity @p[tag=enchantment-continuum_ender_quiver_removing_player] $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] weapon.offhand
tag @p[tag=enchantment-continuum_ender_quiver_removing_player] add enchantment-continuum_ender_quiver_removing_player_disc