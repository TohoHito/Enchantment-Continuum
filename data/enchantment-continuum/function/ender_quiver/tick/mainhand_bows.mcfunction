data modify storage enchantment-continuum:tmp "ender_quiver"."hand" set value "mainhand"
data modify storage enchantment-continuum:tmp "ender_quiver"."UUID" set from entity @s "UUID"
data modify storage enchantment-continuum:tmp "ender_quiver"."id" set from entity @s "SelectedItem"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"."id"
execute \
    unless predicate enchantment-continuum:ender_quiver/has_any_arrow \
    if predicate enchantment-continuum:ender_quiver/has_enderchest_arrow \
    if predicate enchantment-continuum:ender_quiver/is_bow_or_unloaded_crossbow/mainhand \
    run function enchantment-continuum:ender_quiver/bows_modify with storage enchantment-continuum:tmp "ender_quiver"