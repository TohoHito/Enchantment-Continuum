data modify storage enchantment-continuum:tmp "heart_buster"."natural" set value 0
execute if block ~ ~ ~ minecraft:creaking_heart[natural=true] run data modify storage enchantment-continuum:tmp "heart_buster"."natural" set value 1
$setblock $(x) $(y) $(z) minecraft:air destroy
$particle minecraft:explosion $(x) $(y) $(z)
$playsound minecraft:entity.generic.explode block @a $(x) $(y) $(z) 0.7 1