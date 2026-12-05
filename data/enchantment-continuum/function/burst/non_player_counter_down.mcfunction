data modify storage enchantment-continuum:tmp "burst"."count" set from entity @s "data"."enchantment-continuum"."burst"."count"
data modify entity @s "data"."enchantment-continuum"."burst"."count" set compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.count",\
            "fallback":0\
        },\
        "right":1\
    }