tag @s add enchantment-continuum_attribute_set
tag @s add enchantment-continuum_bracing
execute store result storage enchantment-continuum:tmp "bracing"."amount" float 0.4 run data get entity @s "equipment"."legs"."components"."minecraft:enchantments"."enchantment-continuum:bracing"
function enchantment-continuum:bracing/apply with storage enchantment-continuum:tmp "bracing"