$item replace entity @s weapon.mainhand from entity @s $(slot) \
    {\
        "type":"minecraft:sequence",\
        "functions":[\
            {\
                "type":"minecraft:set_count",\
                "count":1,\
                "add":false\
            },\
            {\
                "type":"minecraft:set_components",\
                "components":{\
                    "minecraft:custom_data":{\
                        "enchantment-continuum":{\
                            "ender_quiver_arrow":{\
                                "picked_arrow":1\
                            }\
                        }\
                    }\
                }\
            }\
        ]\
    }
$item modify entity @s $(slot) \
    {\
        "type":"minecraft:set_count",\
        "count":-1,\
        "add":true\
    }
$data modify storage enchantment-continuum:player_data "$(UUID)"."ender_quiver"."ender_chest_slot" set value $(slot)