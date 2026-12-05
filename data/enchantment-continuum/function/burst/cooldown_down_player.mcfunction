$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."cooldown" set compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:player_data",\
            "path":"'$(UUID)'.'burst'.'cooldown'",\
            "fallback":0\
        },\
        "right":1\
    }