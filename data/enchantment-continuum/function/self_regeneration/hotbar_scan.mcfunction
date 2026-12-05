data merge storage enchantment-continuum:tmp {"self_regeneration":{"slot":"hotbar"}}
execute store result storage enchantment-continuum:tmp "self_regeneration"."index" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute store success score @s enchantment-continuum_tmp2 run function enchantment-continuum:self_regeneration/scan_macro with storage enchantment-continuum:tmp "self_regeneration"
execute if score @s enchantment-continuum_tmp2 matches 1 run tag @s add enchantment-continuum_self_regeneration_scan_sccess
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run function enchantment-continuum:self_regeneration/scan_level_damage_set with storage enchantment-continuum:tmp "self_regeneration"
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] store result score @s enchantment-continuum_tmp2 run time query gametime
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players operation @s enchantment-continuum_tmp2 -= @s enchantment-continuum_tmp3
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players set @s enchantment-continuum_tmp3 6000
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players operation @s enchantment-continuum_tmp2 /= @s enchantment-continuum_tmp3
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] if score @s enchantment-continuum_tmp2 matches 0 run tag @s add enchantment-continuum_self_regeneration_scan_parent_sccess
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] if score @s enchantment-continuum_tmp2 matches 0 run tag @s remove enchantment-continuum_self_regeneration_scan_sccess
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:tmp "self_regeneration"."level"
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players operation @s enchantment-continuum_tmp2 *= @s enchantment-continuum_tmp3
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:tmp "self_regeneration"."damage"
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players operation @s enchantment-continuum_tmp3 -= @s enchantment-continuum_tmp2
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players set @s enchantment-continuum_tmp2 0
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players operation @s enchantment-continuum_tmp3 > @s enchantment-continuum_tmp2
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players set @s enchantment-continuum_tmp2 0
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run scoreboard players operation @s enchantment-continuum_tmp3 > @s enchantment-continuum_tmp2
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] store result storage enchantment-continuum:tmp "self_regeneration"."damage" int 1 run scoreboard players get @s enchantment-continuum_tmp3
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] store result storage enchantment-continuum:tmp "self_regeneration"."time" int 1 run time query gametime
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run function enchantment-continuum:self_regeneration/repair_with_level with storage enchantment-continuum:tmp "self_regeneration"
execute if entity @s[tag=enchantment-continuum_self_regeneration_scan_sccess] run tag @s add enchantment-continuum_self_regeneration_scan_parent_sccess
tag @s remove enchantment-continuum_self_regeneration_scan_sccess
scoreboard players add @s enchantment-continuum_tmp1 1
execute if score @s enchantment-continuum_tmp1 matches ..8 run function enchantment-continuum:self_regeneration/hotbar_scan