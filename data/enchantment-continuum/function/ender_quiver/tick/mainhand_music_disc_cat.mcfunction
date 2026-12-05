data modify storage enchantment-continuum:tmp "ender_quiver"."id" set from entity @s "SelectedItem"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"."id"
data modify storage enchantment-continuum:tmp "ender_quiver"."hand" set value "mainhand"
execute \
    if predicate enchantment-continuum:ender_quiver/has_any_arrow \
    unless predicate enchantment-continuum:ender_quiver/is_bow_or_unloaded_crossbow/mainhand \
    run function enchantment-continuum:ender_quiver/disc_to_bows with storage enchantment-continuum:tmp "ender_quiver"
execute \
    if entity @s[gamemode=!survival,gamemode=!adventure] \
    run function enchantment-continuum:ender_quiver/disc_to_bows with storage enchantment-continuum:tmp "ender_quiver"