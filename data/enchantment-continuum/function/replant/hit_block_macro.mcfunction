execute align xyz run summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_replant_pos_marker"]}
$execute align xyz as @n[type=minecraft:marker,tag=enchantment-continuum_replant_pos_marker] at @s run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."pos" set from entity @s "Pos"
execute align xyz run kill @n[type=minecraft:marker,tag=enchantment-continuum_replant_pos_marker]
$data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."enabled" set value 0
$execute if block ~ ~ ~ #enchantment-continuum:replant_enable run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."enabled" set value 1
$execute if block ~ ~ ~ minecraft:wheat run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."block" set value 0
$execute if block ~ ~ ~ minecraft:beetroots run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."block" set value 1
$execute if block ~ ~ ~ minecraft:carrots run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."block" set value 2
$execute if block ~ ~ ~ minecraft:potatoes run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."block" set value 3
$execute if block ~ ~ ~ minecraft:nether_wart run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."block" set value 4
$execute if block ~ ~ ~ minecraft:cocoa run data modify storage enchantment-continuum:player_data "$(UUID)"."replant"."block" set value 5