execute store result score @s enchantment-continuum_smash run data get storage enchantment-continuum:tmp "smash"."attack_tmp"
tag @s add enchantment-continuum_attribute_set
tag @s add enchantment-continuum_smash
attribute @s minecraft:gravity modifier add enchantment-continuum:smash 0.4 add_value
scoreboard players set @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown 10
execute if entity @s[type=#enchantment-continuum:force_smash] run data modify entity @s "Motion"[1] set value -1