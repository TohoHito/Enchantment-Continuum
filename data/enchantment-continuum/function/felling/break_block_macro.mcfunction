$execute store result storage enchantment-continuum:player_data "$(UUID)"."felling"."pos_cast_x" int 1 run data get storage enchantment-continuum:player_data "$(UUID)"."felling"."pos"[0]
$execute store result storage enchantment-continuum:player_data "$(UUID)"."felling"."pos_cast_y" int 1 run data get storage enchantment-continuum:player_data "$(UUID)"."felling"."pos"[1]
$execute store result storage enchantment-continuum:player_data "$(UUID)"."felling"."pos_cast_z" int 1 run data get storage enchantment-continuum:player_data "$(UUID)"."felling"."pos"[2]
$execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:player_data "$(UUID)"."felling"."enabled"
$data modify storage enchantment-continuum:player_data "$(UUID)"."felling"."UUID" set value "$(UUID)"
$execute if score @s enchantment-continuum_tmp3 matches 1 run function enchantment-continuum:felling/fell with storage enchantment-continuum:player_data "$(UUID)"."felling"