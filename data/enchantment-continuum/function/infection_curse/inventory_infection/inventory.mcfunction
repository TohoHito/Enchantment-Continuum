tag @s add returned
scoreboard players remove @s enchantment-continuum_tmp1 9
execute store result storage enchantment-continuum:tmp "infection_curse"."slot_num" int 1 run scoreboard players get @s enchantment-continuum_tmp1
function enchantment-continuum:infection_curse/inventory_infection/inventory_macro with storage enchantment-continuum:tmp "infection_curse"
scoreboard players add @s enchantment-continuum_tmp1 9