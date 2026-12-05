execute align xyz run summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_magnet_pos_marker"]}
$execute align xyz as @n[type=minecraft:marker,tag=enchantment-continuum_magnet_pos_marker] at @s run data modify storage enchantment-continuum:player_data "$(UUID)"."magnet"."pos" set from entity @s "Pos"
execute align xyz run kill @n[type=minecraft:marker,tag=enchantment-continuum_magnet_pos_marker]
$data modify storage enchantment-continuum:player_data "$(UUID)"."magnet"."enabled" set value 1