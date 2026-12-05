tag @s add enchantment-continuum_self
$summon minecraft:marker ~ ~ ~ {"Tags":["enchantment-continuum_felling_marker","enchantment-continuum_id_$(task_id)"]}
$execute if block ~ ~ ~ #enchantment-continuum:logs run scoreboard players set @n[type=minecraft:marker,tag=enchantment-continuum_felling_marker,tag=enchantment-continuum_id_$(task_id),tag=!enchantment-continuum_self] enchantment-continuum_tmp1 6
$execute if block ~ ~ ~ #enchantment-continuum:leaves run scoreboard players operation @n[type=minecraft:marker,tag=enchantment-continuum_felling_marker,tag=enchantment-continuum_id_$(task_id),tag=!enchantment-continuum_self] enchantment-continuum_tmp1 = @s enchantment-continuum_tmp1
$execute if block ~ ~ ~ #enchantment-continuum:leaves run scoreboard players remove @n[type=minecraft:marker,tag=enchantment-continuum_felling_marker,tag=enchantment-continuum_id_$(task_id),tag=!enchantment-continuum_self] enchantment-continuum_tmp1 1
tag @s remove enchantment-continuum_self