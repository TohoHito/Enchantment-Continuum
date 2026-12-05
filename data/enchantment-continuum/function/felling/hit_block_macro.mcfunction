execute align xyz run summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_felling_pos_marker"]}
$execute align xyz as @n[type=minecraft:marker,tag=enchantment-continuum_felling_pos_marker] at @s run data modify storage enchantment-continuum:player_data "$(UUID)"."felling"."pos" set from entity @s "Pos"
execute align xyz run kill @n[type=minecraft:marker,tag=enchantment-continuum_felling_pos_marker]
$execute if block ~ ~ ~ #enchantment-continuum:logs run data modify storage enchantment-continuum:player_data "$(UUID)"."felling"."enabled" set value 1
$execute unless block ~ ~ ~ #enchantment-continuum:logs run data modify storage enchantment-continuum:player_data "$(UUID)"."felling"."enabled" set value 0