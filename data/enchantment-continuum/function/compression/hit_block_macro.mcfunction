execute align xyz run summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_compression_pos_marker"]}
$execute align xyz as @n[type=minecraft:marker,tag=enchantment-continuum_compression_pos_marker] at @s run data modify storage enchantment-continuum:player_data "$(UUID)"."compression"."pos" set from entity @s "Pos"
execute align xyz run kill @n[type=minecraft:marker,tag=enchantment-continuum_compression_pos_marker]
$data modify storage enchantment-continuum:player_data "$(UUID)"."compression"."enabled" set value 1