execute align xyz run summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_adit_pos_marker"]}
$execute align xyz as @n[type=minecraft:marker,tag=enchantment-continuum_adit_pos_marker] at @s run data modify storage enchantment-continuum:player_data "$(UUID)"."adit"."pos" set from entity @s "Pos"
execute align xyz run kill @n[type=minecraft:marker,tag=enchantment-continuum_adit_pos_marker]
$data modify storage enchantment-continuum:player_data "$(UUID)"."adit"."enabled" set value 1
$execute unless block ~ ~ ~ #minecraft:mineable/pickaxe run data modify storage enchantment-continuum:player_data "$(UUID)"."adit"."enabled" set value 0
$execute if block ~ ~ ~ #enchantment-continuum:adit_blacklist run data modify storage enchantment-continuum:player_data "$(UUID)"."adit"."enabled" set value 0