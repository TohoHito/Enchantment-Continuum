function enchantment-continuum:adit/tick0_macro with entity @s
execute if entity @s[tag=enchantment-continuum_adit_break] run function enchantment-continuum:adit/tick0_adit_break
tag @s remove enchantment-continuum_adit_damage