advancement grant @s only enchantment-continuum:enchantment-continuum/felling
function enchantment-continuum:felling/set_attribute
execute \
    store success score @s enchantment-continuum_tmp3 \
    run data modify storage enchantment-continuum:tmp "felling"."task_id" set from storage enchantment-continuum:data "felling"."next_task_id"
execute \
    if score @s enchantment-continuum_tmp3 matches 0 \
    run function enchantment-continuum:felling/task_id_reset
execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:data "felling"."next_task_id"
scoreboard players add @s enchantment-continuum_tmp3 1
execute store result storage enchantment-continuum:data "felling"."next_task_id" int 1 run scoreboard players get @s enchantment-continuum_tmp3
$execute positioned $(pos_cast_x) $(pos_cast_y) $(pos_cast_z) align xyz run function enchantment-continuum:felling/origin_marker_summon with storage enchantment-continuum:tmp "felling"
function enchantment-continuum:felling/task_data_set with storage enchantment-continuum:tmp "felling"
scoreboard players set @s enchantment-continuum_tmp1 6
$execute positioned $(pos_cast_x) $(pos_cast_y) $(pos_cast_z) align xyz positioned ~ ~1 ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
$execute positioned $(pos_cast_x) $(pos_cast_y) $(pos_cast_z) align xyz positioned ~ ~-1 ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
$execute positioned $(pos_cast_x) $(pos_cast_y) $(pos_cast_z) align xyz positioned ~1 ~ ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
$execute positioned $(pos_cast_x) $(pos_cast_y) $(pos_cast_z) align xyz positioned ~-1 ~ ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
$execute positioned $(pos_cast_x) $(pos_cast_y) $(pos_cast_z) align xyz positioned ~ ~ ~1 run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
$execute positioned $(pos_cast_x) $(pos_cast_y) $(pos_cast_z) align xyz positioned ~ ~ ~-1 run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"