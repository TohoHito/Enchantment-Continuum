$execute \
    store result score @s enchantment-continuum_tmp1 \
    run data get storage enchantment-continuum:player_data "$(UUID)"."slot_observation"."slots"[$(count)]."flags"."1"
$execute \
    if score @s enchantment-continuum_tmp1 matches 1 \
    run function enchantment-continuum:evolve/slot_observation/death_reset with storage enchantment-continuum:player_data "$(UUID)"."slot_observation"."slots"[$(count)]

function enchantment-continuum:generic/slot_observation/scan/scan_init with entity @s