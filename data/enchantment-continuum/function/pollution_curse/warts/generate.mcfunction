summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_pollution_curse_wart_marker"]}
execute positioned ~ ~ ~ unless block ~ ~ ~ #enchantment-continuum:unbreakable run function enchantment-continuum:pollution_curse/warts/set_blocks
execute if block ~ ~ ~ #enchantment-continuum:unbreakable run kill @n[tag=enchantment-continuum_pollution_curse_wart_marker]
playsound entity.slime.attack block @a ~ ~ ~ 1 1