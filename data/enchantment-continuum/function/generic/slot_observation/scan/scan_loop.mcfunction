data modify storage enchantment-continuum:tmp "slot_observation"."flag1" set value 0
$execute \
    if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:slots":{"$(slot).$(index)":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:evolve"}]}}}}} \
    run function enchantment-continuum:evolve/slot_observation/scan with storage enchantment-continuum:tmp "slot_observation"

$execute \
    if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:slots":{"$(slot).$(index)":{"predicates":{"minecraft:enchantments":[{"enchantments":"#enchantment-continuum:use_slot_observation"}]}}}}} \
    run function enchantment-continuum:generic/slot_observation/scan/prepare_slots with storage enchantment-continuum:tmp "slot_observation"

execute store success score @s enchantment-continuum_tmp2 store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "slot_observation"."index"
execute if score @s enchantment-continuum_tmp2 matches 0 run return 1
scoreboard players add @s enchantment-continuum_tmp1 1
execute store result storage enchantment-continuum:tmp "slot_observation"."index" byte 1 run scoreboard players get @s enchantment-continuum_tmp1
$execute store success score @s enchantment-continuum_tmp1 if slots entity @s $(slot).$(index)
execute if score @s enchantment-continuum_tmp1 matches 1 run function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"