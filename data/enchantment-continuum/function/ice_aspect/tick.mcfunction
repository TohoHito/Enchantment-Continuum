scoreboard players remove @s enchantment-continuum_ice_time 1
scoreboard players remove @s enchantment-continuum_ice_damage_time 1
particle minecraft:snowflake ~ ~1 ~ 0.25 0.25 0.25 0 1
attribute @s minecraft:movement_speed modifier add enchantment-continuum:ice_slowness -0.45 add_multiplied_total
execute unless entity @s[scores={enchantment-continuum_ice_damage_time=1..}] run function enchantment-continuum:ice_aspect/damage
execute unless entity @s[scores={enchantment-continuum_ice_time=1..}] run function enchantment-continuum:ice_aspect/reset
execute if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_on_fire":true}}} run function enchantment-continuum:ice_aspect/reset