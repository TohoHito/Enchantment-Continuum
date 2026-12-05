$execute store result storage enchantment-continuum:tmp "panning"."x" int 1 run data get storage enchantment-continuum:player_data "$(UUID)"."panning"."pos"[0]
$execute store result storage enchantment-continuum:tmp "panning"."y" int 1 run data get storage enchantment-continuum:player_data "$(UUID)"."panning"."pos"[1]
$execute store result storage enchantment-continuum:tmp "panning"."z" int 1 run data get storage enchantment-continuum:player_data "$(UUID)"."panning"."pos"[2]
$execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:player_data "$(UUID)"."panning"."enabled"
execute \
    if score @s enchantment-continuum_tmp3 matches 1 \
    run function enchantment-continuum:panning/spawn_attempt