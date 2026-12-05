summon minecraft:armor_stand ~ ~ ~ {"Tags":["enchantment-continuum_ender_quiver_right_click_detector_armor_stand"],"Marker":true,"Invisible":true}
$item replace entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand from entity @s weapon.$(hand)
data modify storage enchantment-continuum:tmp "ender_quiver"."bows_item" set from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] "equipment"."mainhand"
$data modify storage enchantment-continuum:data "ender_quiver"."bows_items"."$(id)" set from storage enchantment-continuum:tmp "ender_quiver"."bows_item"
data modify storage enchantment-continuum:tmp "ender_quiver"."is_crossbow" set value 0
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "weapon.$(hand)":{\
                    "items":"minecraft:crossbow"\
                    }\
                }\
            }\
        } \
    run data modify storage enchantment-continuum:tmp "ender_quiver"."is_crossbow" set value 1
data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] "equipment"."mainhand"."id" set value "music_disc_cat"
execute \
    store result score @s enchantment-continuum_tmp1 \
    run data get storage enchantment-continuum:tmp "ender_quiver"."is_crossbow"
$execute if score @s enchantment-continuum_tmp1 matches 0 \
    run item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand \
        {\
            "type":"minecraft:set_components",\
            "components":{\
                "!minecraft:jukebox_playable":{},\
                "minecraft:consumable":{\
                    "animation":"none",\
                    "consume_seconds":0,\
                    "has_consume_particles":false,\
                    "sound":"block.fungus.fall"\
                },\
                "minecraft:use_remainder":{\
                    "id":"music_disc_cat",\
                    "components":{\
                        "!minecraft:jukebox_playable":{},\
                        "minecraft:enchantments":{\
                            "enchantment-continuum:ender_quiver":1\
                        },\
                        "minecraft:custom_data":{\
                            "enchantment-continuum":{\
                                "ender_quiver":{\
                                    "id":$(id)\
                                }\
                            }\
                        },\
                        "minecraft:item_model":"minecraft:bow"\
                    }\
                }\
            }\
        }
$execute if score @s enchantment-continuum_tmp1 matches 1 \
    run item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand \
        {\
            "type":"minecraft:set_components",\
            "components":{\
                "!minecraft:jukebox_playable":{},\
                "minecraft:consumable":{\
                    "animation":"none",\
                    "consume_seconds":0,\
                    "has_consume_particles":false,\
                    "sound":"block.fungus.fall"\
                },\
                "minecraft:use_remainder":{\
                    "id":"music_disc_cat",\
                    "components":{\
                        "!minecraft:jukebox_playable":{},\
                        "minecraft:enchantments":{\
                            "enchantment-continuum:ender_quiver":1\
                        },\
                        "minecraft:custom_data":{\
                            "enchantment-continuum":{\
                                "ender_quiver":{\
                                    "id":$(id)\
                                }\
                            }\
                        },\
                        "minecraft:item_model":"minecraft:crossbow"\
                    }\
                }\
            }\
        }
execute \
    if score @s enchantment-continuum_tmp1 matches 0 \
    run item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand \
        {\
            "type":"minecraft:set_components",\
            "components":{\
                "minecraft:item_model":"minecraft:bow",\
                "minecraft:max_damage":384\
            }\
        }
execute \
    if score @s enchantment-continuum_tmp1 matches 1 \
    run item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand \
        {\
            "type":"minecraft:set_components",\
            "components":{\
                "minecraft:item_model":"minecraft:crossbow",\
                "minecraft:max_damage":465\
            }\
        }
execute \
    if score @s enchantment-continuum_tmp1 matches 0 \
    unless data storage enchantment-continuum:tmp "ender_quiver"."bows_item"."components"."custom_name" \
    unless data storage enchantment-continuum:tmp "ender_quiver"."bows_item"."components"."item_name" \
    run item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand \
        {\
            "type":"minecraft:set_components",\
            "components":{\
                "minecraft:item_name":{\
                    "type":"translatable",\
                    "translate":"item.minecraft.bow"\
                }\
            }\
        }
execute \
    if score @s enchantment-continuum_tmp1 matches 1 \
    unless data storage enchantment-continuum:tmp "ender_quiver"."bows_item"."components"."custom_name" \
    unless data storage enchantment-continuum:tmp "ender_quiver"."bows_item"."components"."item_name" \
    run item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand \
        {\
            "type":"minecraft:set_components",\
            "components":{\
                "minecraft:item_name":{\
                    "type":"translatable",\
                    "translate":"item.minecraft.crossbow"\
                }\
            }\
        }
execute \
    unless data storage enchantment-continuum:tmp "ender_quiver"."bows_item"."components"."rarity" \
    run item modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand \
        {\
            "type":"minecraft:set_components",\
            "components":{\
                "minecraft:rarity":"common"\
            }\
        }
$item replace entity @s weapon.$(hand) from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_right_click_detector_armor_stand]