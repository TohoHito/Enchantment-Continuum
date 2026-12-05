$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "$(ender_chest_slot)":{\
                        "count":{\
                            "min":1\
                        }\
                    }\
                }\
            }\
        } \
    run return \
    run function enchantment-continuum:ender_quiver/after_shot/ender_chest_replace {"ender_chest_slot":$(ender_chest_slot),"hand":"mainhand"}
summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_ender_quiver_arrow_return"],"Marker":true,"Invisible":true}
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_arrow_return] "equipment"."mainhand"."id" set from storage enchantment-continuum:tmp "ender_quiver"."arrow_item_id"
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_arrow_return] "equipment"."mainhand"."count" set value 1
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_arrow_return] "equipment"."mainhand"."components" set from storage enchantment-continuum:tmp "ender_quiver"."arrow_item_components"
$item replace entity @s $(ender_chest_slot) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_arrow_return] weapon.mainhand
item replace entity @s weapon.mainhand with minecraft:air
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_arrow_return]