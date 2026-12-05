execute if entity @s[type=minecraft:player] run function enchantment-continuum:burst/shot_player with entity @s
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:burst/shot_non_player with entity @s
execute if entity @s[type=minecraft:player] run function enchantment-continuum:burst/cooldown_down_player with entity @s
execute if entity @s[type=!minecraft:player] run function enchantment-continuum:burst/cooldown_down_non_player with entity @s