execute if score @s enchantment-continuum_ender_quiver_auto_remove matches -2147483648..2147483647 run scoreboard players add @s enchantment-continuum_ender_quiver_auto_remove 1
execute if score @s[tag=!enchantment-continuum_ender_quiver_bow_using] enchantment-continuum_ender_quiver_auto_remove matches 10.. run function enchantment-continuum:ender_quiver/scoreboard_reset/mainhand
execute \
    if score @s[tag=!enchantment-continuum_ender_quiver_bow_using,tag=enchantment-continuum_ender_quiver_bow_used] enchantment-continuum_ender_quiver_auto_remove matches -2147483648..2147483647 \
    run function enchantment-continuum:ender_quiver/scoreboard_reset/mainhand
tag @s[tag=enchantment-continuum_ender_quiver_bow_using] add enchantment-continuum_ender_quiver_bow_used
tag @s[tag=!enchantment-continuum_ender_quiver_bow_using,tag=enchantment-continuum_ender_quiver_bow_used] remove enchantment-continuum_ender_quiver_bow_used
tag @s remove enchantment-continuum_ender_quiver_bow_using