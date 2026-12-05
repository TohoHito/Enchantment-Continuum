say a
summon minecraft:armor_stand ~ ~ ~ {"Marker":true,"Tags":["enchantment-continuum_ender_quiver_copy"],Invisible:true}
tag @s add enchantment-continuum_ender_quiver_removing_player
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] weapon.mainhand from entity @s $(slot).$(index)
$execute \
    as @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy] \
    at @s \
    if predicate {\
        "type":"minecraft:entity_properties",\
        "entity":"this",\
        "predicate":{\
            "minecraft:slots":{\
                "weapon.mainhand":{\
                    "items":"minecraft:music_disc_cat"\
                }\
            }\
        }\
    } \
    run function enchantment-continuum:ender_quiver/remove_modify_disc {"slot":$(slot),"index":$(index)}
$execute \
    unless entity @s[tag=enchantment-continuum_ender_quiver_removing_player_disc] \
    run function enchantment-continuum:ender_quiver/remove_modify_bows {"slot":$(slot),"index":$(index)}
tag @s remove enchantment-continuum_ender_quiver_removing_player
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_copy]
tag @s remove enchantment-continuum_ender_quiver_removing_player_disc