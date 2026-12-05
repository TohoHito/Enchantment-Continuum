say bow
data remove entity @s "equipment"."offhand"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"
$item replace entity @p[tag=enchantment-continuum_ender_quiver_removing_player] $(slot).$(index) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] weapon.mainhand