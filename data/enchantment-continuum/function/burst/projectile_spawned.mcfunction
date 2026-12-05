scoreboard players set @s enchantment-continuum_tmp1 0
execute if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:nbt":{"crit":true}}} run scoreboard players set @s enchantment-continuum_tmp1 1
function enchantment-continuum:burst/owner_player_check with entity @s
execute \
    if score @s enchantment-continuum_tmp1 matches 1 \
    run function enchantment-continuum:burst/projectile_spawned_crit