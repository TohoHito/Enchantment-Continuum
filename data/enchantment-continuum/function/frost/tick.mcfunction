execute if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_on_fire":true}}} run tag @s remove enchantment-continuum_frost
execute if block ~ ~ ~ #enchantment-continuum:frost_freezable run function enchantment-continuum:frost/make_ice
particle minecraft:snowflake ~ ~ ~ 0.25 0.25 0.25 0 1