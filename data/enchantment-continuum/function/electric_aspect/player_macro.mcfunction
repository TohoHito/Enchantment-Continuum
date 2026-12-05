$data modify storage enchantment-continuum:tmp "electric_aspect"."damage" set from storage enchantment-continuum:player_data "$(UUID)"."electric_aspect"[0]."damage"
$execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:player_data "$(UUID)"."electric_aspect"[0]."time"
execute store result score @s enchantment-continuum_tmp3 run time of enchantment-continuum:gametime query time
execute if score @s enchantment-continuum_tmp2 <= @s enchantment-continuum_tmp3 run function enchantment-continuum:electric_aspect/damage with storage enchantment-continuum:tmp "electric_aspect"
$execute if score @s enchantment-continuum_tmp2 <= @s enchantment-continuum_tmp3 run data remove storage enchantment-continuum:player_data "$(UUID)"."electric_aspect"[0]