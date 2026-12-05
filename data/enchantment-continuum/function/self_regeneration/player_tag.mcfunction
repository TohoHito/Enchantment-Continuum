tag @s add enchantment-continuum_self_regeneration
execute if entity @s[tag=!enchantment-continuum_self_regeneration_doing] run function enchantment-continuum:self_regeneration/scan
advancement revoke @s only enchantment-continuum:self_regeneration_apply_tag