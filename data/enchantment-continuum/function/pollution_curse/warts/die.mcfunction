fill ~-1 ~ ~ ~1 ~ ~ minecraft:air replace minecraft:nether_wart_block destroy
fill ~ ~-1 ~ ~ ~1 ~ minecraft:air replace minecraft:nether_wart_block destroy
fill ~ ~ ~-1 ~ ~ ~1 minecraft:air replace minecraft:nether_wart_block destroy
playsound entity.slime.death block @a ~ ~ ~ 1 1
particle minecraft:block{"block_state":"minecraft:nether_wart_block"} ~ ~ ~ 1 1 1 1 20 normal
particle minecraft:explosion ~ ~ ~ 0 0 0 1 1 normal
kill @s