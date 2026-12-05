data modify storage enchantment-continuum:tmp "burst"."Motion" set from entity @s Motion
data modify storage enchantment-continuum:tmp "burst"."UUID" set from entity @s Owner
function enchantment-continuum:burst/owner_tag with storage enchantment-continuum:tmp "burst"
execute if entity @s[type=minecraft:spectral_arrow] run tag @p[tag=enchantment-continuum_burst_owner] add enchantment-continuum_burst_shot_no_infinity
execute if data entity @s "item"."components"."minecraft:potion_contents" run tag @p[tag=enchantment-continuum_burst_owner] add enchantment-continuum_burst_shot_no_infinity
execute \
    as @n[tag=enchantment-continuum_burst_owner] \
    at @s \
    run function enchantment-continuum:burst/projectile_spawned_owner
data modify storage enchantment-continuum:tmp "burst"."magnitude" set compute default float \
    {\
        "type":"minecraft:pow",\
        "exponent":0.5,\
        "base":{\
            "type":"minecraft:add",\
            "inputs":[\
                {\
                    "type":"minecraft:pow",\
                    "exponent":2,\
                    "base":{\
                        "type":"minecraft:sub",\
                        "left":{\
                            "type":"minecraft:storage",\
                            "storage":"enchantment-continuum:tmp",\
                            "path":"burst.Motion[0]",\
                            "fallback":0\
                        },\
                        "right":{\
                            "type":"minecraft:storage",\
                            "storage":"enchantment-continuum:tmp",\
                            "path":"burst.player_motion[0]",\
                            "fallback":0\
                        }\
                    }\
                },\
                {\
                    "type":"minecraft:pow",\
                    "exponent":2,\
                    "base":{\
                        "type":"minecraft:sub",\
                        "left":{\
                            "type":"minecraft:storage",\
                            "storage":"enchantment-continuum:tmp",\
                            "path":"burst.Motion[1]",\
                            "fallback":0\
                        },\
                        "right":{\
                            "type":"minecraft:storage",\
                            "storage":"enchantment-continuum:tmp",\
                            "path":"burst.player_motion[1]",\
                            "fallback":0\
                        }\
                    }\
                },\
                {\
                    "type":"minecraft:pow",\
                    "exponent":2,\
                    "base":{\
                        "type":"minecraft:sub",\
                        "left":{\
                            "type":"minecraft:storage",\
                            "storage":"enchantment-continuum:tmp",\
                            "path":"burst.Motion[2]",\
                            "fallback":0\
                        },\
                        "right":{\
                            "type":"minecraft:storage",\
                            "storage":"enchantment-continuum:tmp",\
                            "path":"burst.player_motion[2]",\
                            "fallback":0\
                        }\
                    }\
                },\
            ]\
        }\
    }
data modify storage enchantment-continuum:tmp "burst"."spectral" set value 0
execute if entity @s[type=spectral_arrow] run data modify storage enchantment-continuum:tmp "burst"."spectral" set value 1
execute store result score @s enchantment-continuum_tmp1 run data get storage enchantment-continuum:tmp "burst"."owner_is_player"
execute \
    if score @s enchantment-continuum_tmp1 matches 1 \
    run function enchantment-continuum:burst/projectile_spawned_macro with storage enchantment-continuum:tmp "burst"
execute \
    if score @s enchantment-continuum_tmp1 matches 0 \
    as @n[tag=enchantment-continuum_burst_owner] \
    at @s \
    run function enchantment-continuum:burst/projectile_spawned_macro_non_player with storage enchantment-continuum:tmp "burst"
tag @e remove enchantment-continuum_burst_owner