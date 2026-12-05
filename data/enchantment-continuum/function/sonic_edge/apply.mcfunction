clear @s minecraft:book 1
execute if predicate {"type":"minecraft:random_chance","chance":0.5} run tag @s add enchantment-continuum_sonic_edge_random
loot give @s[tag=enchantment-continuum_sonic_edge_random] loot enchantment-continuum:gameplay/sonic_edge_apply
give @s[tag=!enchantment-continuum_sonic_edge_random] minecraft:enchanted_book[minecraft:stored_enchantments={"enchantment-continuum:sonic_edge":1}]
tag @s remove enchantment-continuum_sonic_edge_random