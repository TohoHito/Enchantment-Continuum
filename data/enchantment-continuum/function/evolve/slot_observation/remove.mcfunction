$data modify storage enchantment-continuum:tmp "evolve"."count" set value $(count)
data modify storage enchantment-continuum:tmp "evolve"."UUID" set from entity @s "UUID"
function enchantment-continuum:evolve/slot_observation/remove_macro with storage enchantment-continuum:tmp "evolve"