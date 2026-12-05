execute store result storage enchantment-continuum:tmp "ender_escape"."level" int 1 run data get entity @s "equipment"."head"."components"."minecraft:enchantments"."enchantment-continuum:ender_escape" 10
playsound entity.enderman.teleport player @a ~ ~ ~
particle minecraft:portal ~ ~1 ~ 0.25 0.25 0.25 0 30
function enchantment-continuum:ender_escape/post_attack_macro with storage enchantment-continuum:tmp "ender_escape"
execute at @s run playsound entity.enderman.teleport player @a ~ ~ ~
execute at @s run particle minecraft:portal ~ ~1 ~ 0.25 0.25 0.25 0 30