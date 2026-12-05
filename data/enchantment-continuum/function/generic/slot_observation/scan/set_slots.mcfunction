$data modify storage enchantment-continuum:player_data "$(UUID)"."slot_observation"."slots" append value \
    {\
        "name":"$(slot).$(index)",\
        "flags":{\
            "1":$(flag1)\
        },\
        "item":$(item)\
    }