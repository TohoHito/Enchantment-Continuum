tag @s add enchantment-continuum_pollution_curse_polluted_water
tag @s add enchantment-continuum_attribute_set
effect give @s minecraft:nausea 5 0
attribute @s minecraft:block_break_speed modifier add enchantment-continuum:polluted_water -0.5 add_multiplied_total
execute if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:nbt":{"Air":0s}}} run effect give @s minecraft:wither 5 4