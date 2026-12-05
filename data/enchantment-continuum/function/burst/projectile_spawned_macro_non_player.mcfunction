data modify entity @s "data"."enchantment-continuum"."burst"."magnitude" set from storage enchantment-continuum:tmp "burst"."magnitude"
data modify entity @s "data"."enchantment-continuum"."burst"."arrow" set from entity @s
data modify entity @s "data"."enchantment-continuum"."burst"."spectral" set from storage enchantment-continuum:tmp "burst"."spectral"
data modify entity @s "data"."enchantment-continuum"."burst"."count" set from storage enchantment-continuum:tmp "burst"."level"
data modify entity @s "data"."enchantment-continuum"."burst"."cooldown" set compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:resource",\
            "path":"burst_shot_cooldown",\
            "fallback":0\
        },\
        "right":1\
    }