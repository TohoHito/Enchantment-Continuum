execute align xyz run summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_smelting_touch_pos_marker"]}
$execute align xyz as @n[type=minecraft:marker,tag=enchantment-continuum_smelting_touch_pos_marker] at @s run data modify storage enchantment-continuum:player_data "$(UUID)"."smelting_touch"."pos" set from entity @s "Pos"
execute align xyz run kill @n[type=minecraft:marker,tag=enchantment-continuum_smelting_touch_pos_marker]
$data modify storage enchantment-continuum:player_data "$(UUID)"."smelting_touch"."enabled" set value 1