data modify storage enchantment-continuum:tmp "burst"."cooldown" set from entity @s "data"."enchantment-continuum"."burst"."cooldown"
data modify entity @s "data"."enchantment-continuum"."burst"."cooldown" set compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.cooldown",\
            "fallback":0\
        },\
        "right":1\
    }