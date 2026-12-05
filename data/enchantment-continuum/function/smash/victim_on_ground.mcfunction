execute store result storage enchantment-continuum:tmp "smash"."damage" float 0.1 run data get storage enchantment-continuum:tmp "smash"."attack_tmp"
function enchantment-continuum:smash/damage with storage enchantment-continuum:tmp "smash"
particle minecraft:dust{"color":[0.2,0.2,0.2],scale:2} ~ ~ ~ 0.25 0.25 0.25 0 20
scoreboard players set @s enchantment-continuum_cooldown_of_damage_bypasses_cooldown 10