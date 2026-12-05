data modify storage enchantment-continuum:tmp "burst"."player_motion" set from entity @s "Motion"
data modify storage enchantment-continuum:tmp "burst"."Pos" set from entity @s "Pos"
execute \
    if data entity @s "SelectedItem" \
    if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:slots":{"weapon.mainhand":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:burst"}]}}}}} \
    run data modify storage enchantment-continuum:tmp "burst"."level" set from entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:burst"
execute \
    if data entity @s "equipment"."mainhand" \
    if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:slots":{"weapon.mainhand":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:burst"}]}}}}} \
    run data modify storage enchantment-continuum:tmp "burst"."level" set from entity @s "equipment"."mainhand"."components"."minecraft:enchantments"."enchantment-continuum:burst"
execute \
    if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:slots":{"weapon.offhand":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:burst"}]}}}}} \
    run data modify storage enchantment-continuum:tmp "burst"."level" set from entity @s "equipment"."offhand"."components"."minecraft:enchantments"."enchantment-continuum:burst"
tag @s add enchantment-continuum_burst_shot
tag @s add enchantment-continuum_attribute_set
data modify storage enchantment-continuum:tmp "burst"."owner_is_player" set value 0
execute \
    if entity @s[type=minecraft:player] \
    run data modify storage enchantment-continuum:tmp "burst"."owner_is_player" set value 1