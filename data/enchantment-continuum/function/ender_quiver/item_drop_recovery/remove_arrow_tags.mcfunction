execute \
    store success score @s enchantment-continuum_tmp3 \
    run function enchantment-continuum:generic/scan/scan \
        {\
            "predicate":{\
                "predicates":{\
                    "minecraft:custom_data":{\
                        "enchantment-continuum":{\
                            "ender_quiver_arrow":{\
                                "picked_arrow":1\
                            }\
                        }\
                    }\
                }\
            },\
            "predicate_not":{\
                "predicates":{\
                    "minecraft:custom_data":{\
                        "enchantment-continuum":{\
                            "ender_quiver":{\
                                "minecraft:written_book_content":{}\
                            }\
                        }\
                    }\
                }\
            }\
        }
execute \
    if score @s enchantment-continuum_tmp3 matches 1 \
    run function enchantment-continuum:ender_quiver/item_drop_recovery/remove_arrow_tags_macro with storage enchantment-continuum:tmp "scan"."result"