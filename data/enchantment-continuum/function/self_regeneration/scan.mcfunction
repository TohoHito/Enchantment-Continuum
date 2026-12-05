tag @s add enchantment-continuum_self_regeneration_doing
advancement grant @s only enchantment-continuum:self_regeneration_apply_tag
scoreboard players set @s enchantment-continuum_tmp1 0
scoreboard players set @s enchantment-continuum_tmp2 0
scoreboard players set @s enchantment-continuum_tmp3 0
function enchantment-continuum:self_regeneration/inventory_scan
scoreboard players set @s enchantment-continuum_tmp1 0
function enchantment-continuum:self_regeneration/hotbar_scan
function enchantment-continuum:self_regeneration/head_scan
function enchantment-continuum:self_regeneration/chest_scan
function enchantment-continuum:self_regeneration/legs_scan
function enchantment-continuum:self_regeneration/feet_scan
function enchantment-continuum:self_regeneration/offhand_scan
execute if entity @s[tag=!enchantment-continuum_self_regeneration_scan_parent_sccess] run tag @s remove enchantment-continuum_self_regeneration
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "self_regeneration"."success"
execute unless score @s enchantment-continuum_tmp1 matches 1 run schedule function enchantment-continuum:self_regeneration/fail_kill 1s append
tag @s remove enchantment-continuum_self_regeneration_scan_parent_sccess
tag @s remove enchantment-continuum_self_regeneration_doing