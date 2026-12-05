execute at @s run summon minecraft:marker ^ ^ ^1 {"Tags":["enchantment-continuum_burst_marker"]}
data modify storage enchantment-continuum:tmp "burst"."marker_pos" set from entity @n[type=minecraft:marker,tag=enchantment-continuum_burst_marker] "Pos"
kill @e[type=minecraft:marker,tag=enchantment-continuum_burst_marker]
data modify storage enchantment-continuum:tmp "burst"."Pos" set from entity @s "Pos"
data remove storage enchantment-continuum:tmp "burst"."unit_vector"
data modify storage enchantment-continuum:tmp "burst"."unit_vector" append compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.marker_pos[0]",\
            "fallback":0\
        },\
        "right":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.Pos[0]",\
            "fallback":0\
        }\
    }
data modify storage enchantment-continuum:tmp "burst"."unit_vector" append compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.marker_pos[1]",\
            "fallback":0\
        },\
        "right":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.Pos[1]",\
            "fallback":0\
        }\
    }
data modify storage enchantment-continuum:tmp "burst"."unit_vector" append compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.marker_pos[2]",\
            "fallback":0\
        },\
        "right":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:tmp",\
            "path":"burst.Pos[2]",\
            "fallback":0\
        }\
    }