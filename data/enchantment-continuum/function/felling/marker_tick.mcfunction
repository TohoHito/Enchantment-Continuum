execute positioned ~ ~1 ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
execute positioned ~ ~-1 ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
execute positioned ~1 ~ ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
execute positioned ~-1 ~ ~ run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
execute positioned ~ ~ ~1 run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
execute positioned ~ ~ ~-1 run function enchantment-continuum:felling/marker_summon with storage enchantment-continuum:tmp "felling"
scoreboard players set @s enchantment-continuum_tmp2 0
execute unless block ~ ~ ~ #enchantment-continuum:logs_or_leaves run scoreboard players set @s enchantment-continuum_tmp2 1
$data modify storage enchantment-continuum:tmp "felling"."UUID" set from storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."UUID"
$data modify storage enchantment-continuum:tmp "felling"."item"."id" set from storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."tool"."id"
$data modify storage enchantment-continuum:tmp "felling"."item"."enchantments" set from storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."tool"."components"."minecraft:enchantments"
$execute if data storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."tool"."components"."minecraft:tool" run data modify storage enchantment-continuum:tmp "felling"."item"."tool" set from storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."tool"."components"."minecraft:tool"
$execute if data storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."tool"."components"."minecraft:tool" run data modify storage enchantment-continuum:tmp "felling"."item"."has_tool" set value 1
$execute unless data storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."tool"."components"."minecraft:tool" run data modify storage enchantment-continuum:tmp "felling"."item"."has_tool" set value 0
$execute unless data storage enchantment-continuum:data "felling"."tasks"."$(task_id)"."tool"."components"."minecraft:tool" run data modify storage enchantment-continuum:tmp "felling"."item"."tool" set value {"rules":[{"blocks":"minecraft:dirt","speed":100000,"correct_for_drops":true}],damage_per_block:1}
function enchantment-continuum:felling/item_summon with storage enchantment-continuum:tmp "felling"."item"
setblock ~ ~ ~ minecraft:air destroy
execute positioned ~-0.25 ~-0.25 ~-0.25 run kill @e[type=minecraft:item,dx=1.5,dy=1.5,dz=1.5,tag=!enchantment-continuum_felling_item,nbt={"Age":0s}]
execute if data storage enchantment-continuum:tmp "felling"."item"."enchantments"."enchantment-continuum:smelting_touch" run function enchantment-continuum:felling/smelting_touch
execute if data storage enchantment-continuum:tmp "felling"."item"."enchantments"."enchantment-continuum:magnet" positioned ~-0.25 ~-0.25 ~-0.25 as @e[type=item,dx=1.5,dy=1.5,dz=1.5,tag=enchantment-continuum_felling_item,nbt={"Age":0s}] at @s run function enchantment-continuum:magnet/processing with storage enchantment-continuum:tmp "felling"
$execute if score @s enchantment-continuum_tmp2 matches 1 as @n[type=minecraft:marker,tag=enchantment-continuum_felling_origin,tag=enchantment-continuum_id_$(task_id)] at @s run tag @s add enchantment-continuum_felling_origin_loop
kill @s