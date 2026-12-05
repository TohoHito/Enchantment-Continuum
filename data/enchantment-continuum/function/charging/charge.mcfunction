tag @s add enchantment-continuum_attribute_set
tag @s add enchantment-continuum_charging
scoreboard players set @s enchantment-continuum_charging 600
function enchantment-continuum:generic/apply_modifier_all/player {"modifier":"{\"function\":\"minecraft:enchant_randomly\",\"options\":\"enchantment-continuum:charged\"}"}