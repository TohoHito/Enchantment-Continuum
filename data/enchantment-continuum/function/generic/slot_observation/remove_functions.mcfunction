$execute \
    store result score @s enchantment-continuum_tmp2 \
    run data get storage enchantment-continuum:player_data "$(UUID)"."slot_observation"."slots"[$(count)]."flags"."1"
$execute if score @s enchantment-continuum_tmp2 matches 1 run function enchantment-continuum:evolve/slot_observation/remove {"count":"$(count)"}

$data remove storage enchantment-continuum:player_data "$(UUID)"."slot_observation"."slots"[$(count)]
scoreboard players remove @s enchantment-continuum_tmp1 1