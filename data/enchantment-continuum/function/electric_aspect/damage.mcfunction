$damage @s $(damage) enchantment-continuum:lightning_bolt_bypasses_cooldown
particle minecraft:electric_spark ~ ~1 ~ 0.25 0.25 0.25 1 10 force
particle minecraft:electric_spark ~ ~1 ~ 0.25 0.25 0.25 1 20 normal
playsound entity.firework_rocket.twinkle master @a ~ ~ ~ 2
tag @s add enchantment-continuum_electric_aspect_damage
execute if entity @s[type=minecraft:creeper] run data modify entity @s "powered" set value true