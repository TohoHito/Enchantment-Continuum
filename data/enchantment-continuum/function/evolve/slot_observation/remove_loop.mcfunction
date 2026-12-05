$execute \
    store result score @s enchantment-continuum_tmp3 \
    run data get storage enchantment-continuum:player_data \
        "$(UUID)"."evolve"."owning_id"[$(remove_loop)]
$execute \
    store result score @s enchantment-continuum_tmp2 \
    run data get storage enchantment-continuum:player_data \
        "$(UUID)"."slot_observation"."slots"[$(count)]."item"."components"."minecraft:custom_data"."enchantment-continuum"."evolve"."id"

execute \
    if score @s enchantment-continuum_tmp2 = @s enchantment-continuum_tmp3 \
    run scoreboard players set @s enchantment-continuum_tmp3 0
execute \
    store result score @s enchantment-continuum_tmp2 \
    run data get storage enchantment-continuum:tmp "evolve"."remove_loop"
scoreboard players add @s enchantment-continuum_tmp2 1
execute \
    if score @s enchantment-continuum_tmp3 matches 0 \
    run function enchantment-continuum:evolve/slot_observation/remove_id with storage enchantment-continuum:tmp "evolve"
execute \
    store result storage enchantment-continuum:tmp "evolve"."remove_loop" int 1 \
    run scoreboard players get @s enchantment-continuum_tmp2

execute \
    store success score @s enchantment-continuum_tmp3 \
    run function enchantment-continuum:evolve/slot_observation/remove_loop_end_check with storage enchantment-continuum:tmp "evolve"

execute \
    if score @s enchantment-continuum_tmp3 matches 1 \
    run function enchantment-continuum:evolve/slot_observation/remove_loop with storage enchantment-continuum:tmp "evolve"