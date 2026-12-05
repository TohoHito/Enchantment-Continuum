execute \
    store result score @s enchantment-continuum_tmp1 \
    run data get entity @s "data"."enchantment-continuum"."burst"."cooldown"
execute if score @s enchantment-continuum_tmp1 matches 1.. run return fail
execute \
    store result score @s enchantment-continuum_tmp3 \
    run data get entity @s "data"."enchantment-continuum"."burst"."spectral"
data modify storage enchantment-continuum:tmp "burst"."arrow" set from entity @s "data"."enchantment-continuum"."burst"."arrow"
data modify storage enchantment-continuum:tmp "burst"."Rotation" set from entity @s "Rotation"
data modify storage enchantment-continuum:tmp burst.Rotation[0] set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"enchantment-continuum:tmp","path":"burst.Rotation[0]","fallback":0},-1]}
data modify storage enchantment-continuum:tmp burst.Rotation[1] set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"enchantment-continuum:tmp","path":"burst.Rotation[1]","fallback":0},-1]}
function enchantment-continuum:burst/summon_arrow with storage enchantment-continuum:tmp "burst"
function enchantment-continuum:burst/update_unit_vector.
data modify storage enchantment-continuum:tmp burst."player_motion" set from entity @s "Motion"
data modify storage enchantment-continuum:tmp "burst"."magnitude" set from entity @s "data"."enchantment-continuum"."burst"."magnitude"
data remove storage enchantment-continuum:tmp "burst"."vector"
data modify storage enchantment-continuum:tmp "burst"."vector" append compute default float \
    {\
        "type":"minecraft:add",\
        "inputs":[\
            {\
                "type":"minecraft:mul",\
                "inputs":[\
                    {\
                        "type":"minecraft:storage",\
                        "storage":"enchantment-continuum:tmp",\
                        "path":"burst.unit_vector[0]",\
                        "fallback":0\
                    },\
                    {\
                        "type":"minecraft:storage",\
                        "storage":"enchantment-continuum:tmp",\
                        "path":"burst.magnitude",\
                        "fallback":0\
                    },\
                ]\
            },\
            {\
                "type":"minecraft:storage",\
                "storage":"enchantment-continuum:tmp",\
                "path":"burst.player_motion[0]",\
                "fallback":0\
            }\
        ]\
    }
    data modify storage enchantment-continuum:tmp "burst"."vector" append compute default float \
    {\
        "type":"minecraft:add",\
        "inputs":[\
            {\
                "type":"minecraft:mul",\
                "inputs":[\
                    {\
                        "type":"minecraft:storage",\
                        "storage":"enchantment-continuum:tmp",\
                        "path":"burst.unit_vector[1]",\
                        "fallback":0\
                    },\
                    {\
                        "type":"minecraft:storage",\
                        "storage":"enchantment-continuum:tmp",\
                        "path":"burst.magnitude",\
                        "fallback":0\
                    },\
                ]\
            },\
            {\
                "type":"minecraft:storage",\
                "storage":"enchantment-continuum:tmp",\
                "path":"burst.player_motion[1]",\
                "fallback":0\
            }\
        ]\
    }
data modify storage enchantment-continuum:tmp "burst"."vector" append compute default float \
    {\
        "type":"minecraft:add",\
        "inputs":[\
            {\
                "type":"minecraft:mul",\
                "inputs":[\
                    {\
                        "type":"minecraft:storage",\
                        "storage":"enchantment-continuum:tmp",\
                        "path":"burst.unit_vector[2]",\
                        "fallback":0\
                    },\
                    {\
                        "type":"minecraft:storage",\
                        "storage":"enchantment-continuum:tmp",\
                        "path":"burst.magnitude",\
                        "fallback":0\
                    },\
                ]\
            },\
            {\
                "type":"minecraft:storage",\
                "storage":"enchantment-continuum:tmp",\
                "path":"burst.player_motion[2]",\
                "fallback":0\
            }\
        ]\
    }
data modify storage enchantment-continuum:tmp "burst"."UUID" set from entity @s "UUID"
execute \
    as @n[type=#minecraft:arrows,tag=enchantment-continuum_burst_children_shot] \
    at @s \
    run function enchantment-continuum:burst/arrow_modify with storage enchantment-continuum:tmp "burst"
function enchantment-continuum:burst/non_player_counter_down
execute \
    store result score @s enchantment-continuum_tmp3 \
    run data get entity @s "data"."enchantment-continuum"."burst"."count"
execute if score @s enchantment-continuum_tmp3 matches ..0 run function enchantment-continuum:burst/shot_stop
data modify entity @s "data"."enchantment-continuum"."burst"."cooldown" set from storage enchantment-continuum:resource "burst_shot_cooldown"
playsound minecraft:entity.arrow.shoot hostile @a ~ ~ ~ 1 1.2