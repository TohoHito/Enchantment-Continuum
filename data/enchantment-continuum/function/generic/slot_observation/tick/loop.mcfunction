$execute \
    unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:slots":{"$(slot_and_index)":{"predicates":{"minecraft:enchantments":[{"enchantments":"#enchantment-continuum:use_slot_observation"}]}}}}} \
    run function enchantment-continuum:generic/slot_observation/remove_functions with storage enchantment-continuum:tmp "slot_observation"
scoreboard players add @s enchantment-continuum_tmp1 1
execute store result storage enchantment-continuum:tmp "slot_observation"."count" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute store success score @s enchantment-continuum_tmp3 run function enchantment-continuum:generic/slot_observation/tick/loop_end_check with storage enchantment-continuum:tmp "slot_observation"
function enchantment-continuum:generic/slot_observation/tick/slot_and_index_set with storage enchantment-continuum:tmp "slot_observation"
execute if score @s enchantment-continuum_tmp3 matches 1 run function enchantment-continuum:generic/slot_observation/tick/loop with storage enchantment-continuum:tmp "slot_observation"