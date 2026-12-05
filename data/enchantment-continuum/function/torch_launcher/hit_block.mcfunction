execute align xyz run summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_torch_launcher_marker"]}
execute as @n[type=minecraft:marker,tag=enchantment-continuum_torch_launcher_marker] at @s run function enchantment-continuum:torch_launcher/marker_position
execute at @s align xyz summon minecraft:marker run function enchantment-continuum:torch_launcher/arrow_position
execute at @s run function enchantment-continuum:torch_launcher/pos_check
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "torch_launcher"."arrow_pos"."x"
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "torch_launcher"."marker_pos"."x"
execute if score @s enchantment-continuum_tmp1 > @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_x_arrow_greater
execute if score @s enchantment-continuum_tmp1 = @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_x_equal
execute if score @s enchantment-continuum_tmp1 < @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_x_marker_greater
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "torch_launcher"."arrow_pos"."y"
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "torch_launcher"."marker_pos"."y"
execute if score @s enchantment-continuum_tmp1 > @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_y_arrow_greater
execute if score @s enchantment-continuum_tmp1 = @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_y_equal
execute if score @s enchantment-continuum_tmp1 < @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_y_marker_greater
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "torch_launcher"."arrow_pos"."z"
execute store result score @s enchantment-continuum_tmp2 run data get storage enchantment-continuum:tmp "torch_launcher"."marker_pos"."z"
execute if score @s enchantment-continuum_tmp1 > @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_z_arrow_greater
execute if score @s enchantment-continuum_tmp1 = @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_z_equal
execute if score @s enchantment-continuum_tmp1 < @s enchantment-continuum_tmp2 run tag @s add enchantment-continuum_torch_launcher_z_marker_greater
scoreboard players set @s enchantment-continuum_tmp3 0
execute if entity @s[tag=enchantment-continuum_torch_launcher_y_equal,tag=enchantment-continuum_torch_launcher_z_equal,tag=enchantment-continuum_torch_launcher_x_arrow_greater] at @s align xyz store success score @s enchantment-continuum_tmp3 run setblock ~ ~ ~ minecraft:wall_torch[facing=east] keep
execute if entity @s[tag=enchantment-continuum_torch_launcher_y_equal,tag=enchantment-continuum_torch_launcher_z_equal,tag=enchantment-continuum_torch_launcher_x_marker_greater] at @s align xyz store success score @s enchantment-continuum_tmp3 run setblock ~ ~ ~ minecraft:wall_torch[facing=west] keep
execute if entity @s[tag=enchantment-continuum_torch_launcher_y_equal,tag=enchantment-continuum_torch_launcher_x_equal,tag=enchantment-continuum_torch_launcher_z_arrow_greater] at @s align xyz store success score @s enchantment-continuum_tmp3 run setblock ~ ~ ~ minecraft:wall_torch[facing=south] keep
execute if entity @s[tag=enchantment-continuum_torch_launcher_y_equal,tag=enchantment-continuum_torch_launcher_x_equal,tag=enchantment-continuum_torch_launcher_z_marker_greater] at @s align xyz store success score @s enchantment-continuum_tmp3 run setblock ~ ~ ~ minecraft:wall_torch[facing=north] keep
execute if entity @s[tag=enchantment-continuum_torch_launcher_x_equal,tag=enchantment-continuum_torch_launcher_z_equal,tag=enchantment-continuum_torch_launcher_y_arrow_greater] at @s align xyz store success score @s enchantment-continuum_tmp3 run setblock ~ ~ ~ minecraft:torch keep
execute if score @s enchantment-continuum_tmp3 matches 1.. run function enchantment-continuum:torch_launcher/arrow_kill
tag @s remove enchantment-continuum_torch_launcher_x_arrow_greater
tag @s remove enchantment-continuum_torch_launcher_x_equal
tag @s remove enchantment-continuum_torch_launcher_x_marker_greater
tag @s remove enchantment-continuum_torch_launcher_y_arrow_greater
tag @s remove enchantment-continuum_torch_launcher_y_equal
tag @s remove enchantment-continuum_torch_launcher_y_marker_greater
tag @s remove enchantment-continuum_torch_launcher_z_arrow_greater
tag @s remove enchantment-continuum_torch_launcher_z_equal
tag @s remove enchantment-continuum_torch_launcher_z_marker_greater