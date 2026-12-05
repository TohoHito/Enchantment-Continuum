execute store result score @s enchantment-continuum_tmp1 run data get entity @s "equipment"."chest"."components"."minecraft:enchantments"."enchantment-continuum:rage"
scoreboard players remove @s enchantment-continuum_tmp1 1
execute store result storage enchantment-continuum:tmp "rage"."amplifier" int 1 run scoreboard players get @s enchantment-continuum_tmp1
function enchantment-continuum:rage/effect_apply with storage enchantment-continuum:tmp "rage"