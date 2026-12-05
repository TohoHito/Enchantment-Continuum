scoreboard players set @s enchantment-continuum_tmp1 0
execute store success score @s enchantment-continuum_tmp1 run function enchantment-continuum:pollution_curse/grower/grow_loop
execute if score @s enchantment-continuum_tmp1 matches 0 run function enchantment-continuum:pollution_curse/grower/die
execute if predicate {"type":"minecraft:random_chance","chance":0.15} run function enchantment-continuum:pollution_curse/grower/natural_die
execute positioned ~ ~1 ~ unless block ~ ~ ~ #enchantment-continuum:unbreakable if predicate enchantment-continuum:pollution_curse/in_biome positioned ~ ~-1 ~ if entity @s[tag=!enchantment-continuum_pollution_curse_killed] run function enchantment-continuum:pollution_curse/grower/set_block_and_tp