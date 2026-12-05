tp @s ~ ~ ~
tag @s add enchantment-continuum_air_leap_do_jump
tag @s add enchantment-continuum_air_leap_cooldown
summon minecraft:marker ~ ~ ~ {"Rotation":[0,0],"Tags":["enchantment-continuum_air_leap_origin"]}
data modify entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin] "Rotation"[1] set from entity @s "Rotation".[1]
execute as @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin] at @s run summon minecraft:marker ^ ^ ^1 {"Tags":["enchantment-continuum_air_leap_marker"]}
execute store result score @s enchantment-continuum_tmp1 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_marker] "Pos"[2] 100
execute store result score @s enchantment-continuum_tmp2 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin] "Pos"[2] 100
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result storage enchantment-continuum:tmp "air_leap"."x1" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute store result score @s enchantment-continuum_tmp1 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_marker] "Pos"[1] 100
execute store result score @s enchantment-continuum_tmp2 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin] "Pos"[1] 100
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result storage enchantment-continuum:tmp "air_leap"."y1" int 1 run scoreboard players get @s enchantment-continuum_tmp1
kill @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_marker]
execute as @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin] at @s run summon minecraft:marker ^ ^1 ^ {"Tags":["enchantment-continuum_air_leap_marker"]}
execute store result score @s enchantment-continuum_tmp1 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_marker] "Pos"[2] 100
execute store result score @s enchantment-continuum_tmp2 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin] "Pos"[2] 100
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result storage enchantment-continuum:tmp "air_leap"."x2" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute store result score @s enchantment-continuum_tmp1 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_marker] "Pos"[1] 100
execute store result score @s enchantment-continuum_tmp2 run data get entity @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin] "Pos"[1] 100
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result storage enchantment-continuum:tmp "air_leap"."y2" int 1 run scoreboard players get @s enchantment-continuum_tmp1
kill @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_marker]
kill @n[type=minecraft:marker,tag=enchantment-continuum_air_leap_origin]
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "air_leap"."x2"
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "air_leap"."y1"
scoreboard players operation @s enchantment-continuum_tmp1 *= @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "air_leap"."x1"
execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:tmp "air_leap"."y2"
scoreboard players operation @s enchantment-continuum_tmp2 *= @s enchantment-continuum_tmp3
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "air_leap"."x2" 10000
scoreboard players operation @s enchantment-continuum_tmp2 /= @s enchantment-continuum_tmp1
execute store result storage enchantment-continuum:tmp "air_leap"."a" int 1 run scoreboard players get @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "air_leap"."x1"
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "air_leap"."y2"
scoreboard players operation @s enchantment-continuum_tmp1 *= @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "air_leap"."x2"
execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:tmp "air_leap"."y1"
scoreboard players operation @s enchantment-continuum_tmp2 *= @s enchantment-continuum_tmp3
scoreboard players operation @s enchantment-continuum_tmp1 -= @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "air_leap"."x1" 10000
scoreboard players operation @s enchantment-continuum_tmp2 /= @s enchantment-continuum_tmp1
execute store result storage enchantment-continuum:tmp "air_leap"."b" int 1 run scoreboard players get @s enchantment-continuum_tmp2
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "air_leap"."a"
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "air_leap"."b"