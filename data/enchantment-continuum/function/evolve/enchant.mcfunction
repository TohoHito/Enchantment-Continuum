tag @s add enchantment-continuum_evolve_applying
execute store success score @s enchantment-continuum_tmp3 run function enchantment-continuum:generic/scan/scan {"predicate":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:evolve"}]}},"predicate_not":{"predicates":{"minecraft:custom_data":{"enchantment-continuum":{"evolve":{}}}}}}
execute if score @s enchantment-continuum_tmp3 matches 1 run function enchantment-continuum:evolve/enchant_modify with storage enchantment-continuum:tmp "scan"."result"
tag @s remove enchantment-continuum_evolve_applying
advancement revoke @s only enchantment-continuum:evolve_enchant