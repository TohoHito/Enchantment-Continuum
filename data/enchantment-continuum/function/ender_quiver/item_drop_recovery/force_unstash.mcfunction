summon minecraft:item ~ ~ ~ {"Age":0,"PickupDelay":0,"Tags":[enchantment-continuum_ender_quiver_force_unstash_item],"Item":{"id":"minecraft:oak_log"}}
$data modify entity @n[type=minecraft:item,tag=enchantment-continuum_ender_quiver_force_unstash_item] "Item" set from storage enchantment-continuum:player_data "$(UUID)"."ender_quiver"."stashed_item"
$data modify storage enchantment-continuum:player_data "$(UUID)"."ender_quiver"."stashed_item" set value {}
tag @s remove enchantment-continuum_ender_quiver_stashed