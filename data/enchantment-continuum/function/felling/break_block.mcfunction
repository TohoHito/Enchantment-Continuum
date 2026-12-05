execute \
    if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":false}}} \
    if entity @s[tag=!enchantment-continuum_attacking_tick,tag=!enchantment-continuum_axe_right_click_tick] \
    run function enchantment-continuum:felling/break_block_macro with entity @s