tag @s remove enchantment-continuum_felling_origin_loop
function enchantment-continuum:felling/origin_tick_macro with entity @s "data"."enchantment-continuum"."felling"
execute if entity @s[tag=enchantment-continuum_felling_origin_loop] run function enchantment-continuum:felling/origin_tick