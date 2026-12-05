summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_evolve_modifier"],"Marker":true,"Invisible":true}
item replace entity @n[tag=enchantment-continuum_evolve_modifier,type=minecraft:armor_stand] weapon.mainhand from entity @s weapon.mainhand
execute as @n[tag=enchantment-continuum_evolve_modifier,type=minecraft:armor_stand] run function enchantment-continuum:evolve/post_attack/modifier
item replace entity @s weapon.mainhand from entity @n[tag=enchantment-continuum_evolve_modifier,type=minecraft:armor_stand] weapon.mainhand
kill @e[tag=enchantment-continuum_evolve_modifier,type=minecraft:armor_stand]
tag @a remove enchantment-continuum_evolve_attacked_tick