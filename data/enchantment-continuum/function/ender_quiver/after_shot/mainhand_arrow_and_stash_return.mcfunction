$execute \
    if predicate \
        {\
            "type":"minecraft:any_of",\
            "terms":[\
                {\
                    "type":"minecraft:entity_properties",\
                    "entity":"this",\
                    "predicate":{\
                        "minecraft:slots":{\
                            "$(ender_chest_slot)":{\
                                "count":0\
                            }\
                        }\
                    }\
                },\
                {\
                    "type":"minecraft:entity_properties",\
                    "entity":"this",\
                    "predicate":{\
                        "minecraft:slots":{\
                            "$(ender_chest_slot)":{\
                                "items":"$(arrow_item_id)",\
                                "components":$(arrow_item_components)\
                            }\
                        }\
                    }\
                }\
            ]\
        } \
    run function enchantment-continuum:ender_quiver/after_shot/mainhand_arrow_return with storage enchantment-continuum:tmp "ender_quiver"