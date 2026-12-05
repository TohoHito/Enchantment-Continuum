advancement revoke @s only enchantment-continuum:ender_quiver_use
data modify storage enchantment-continuum:tmp "ender_quiver"."UUID" set from entity @s "UUID"
scoreboard players set @s enchantment-continuum_ender_quiver_auto_remove 0
execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "weapon.mainhand":{\
                        "items":"minecraft:music_disc_cat",\
                        "predicates":{\
                            "minecraft:enchantments":[\
                                {\
                                    "enchantments":"enchantment-continuum:ender_quiver"\
                                }\
                            ]\
                        }\
                    }\
                }\
            }\
        } \
    run function enchantment-continuum:ender_quiver/use_disc/mainhand with storage enchantment-continuum:tmp "ender_quiver"
execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "weapon.offhand":{\
                        "items":"minecraft:music_disc_cat",\
                        "predicates":{\
                            "minecraft:enchantments":[\
                                {\
                                    "enchantments":"enchantment-continuum:ender_quiver"\
                                }\
                            ]\
                        }\
                    }\
                }\
            }\
        } \
    run function enchantment-continuum:ender_quiver/use_disc/offhand with storage enchantment-continuum:tmp "ender_quiver"