$execute \
    store result score @s enchantment-continuum_tmp1 \
    run data get storage enchantment-continuum:player_data "$(UUID)"."burst"."cooldown"
execute if score @s enchantment-continuum_tmp1 matches 1.. run return fail
$data modify storage enchantment-continuum:tmp "burst"."item" set from storage enchantment-continuum:player_data "$(UUID)"."burst"."arrow"."item"
data remove storage enchantment-continuum:tmp "burst"."item"."components"."minecraft:intangible_projectile"
execute unless data storage enchantment-continuum:tmp "burst"."item"."components" run data modify storage enchantment-continuum:tmp "burst"."item"."components" set value {}
execute \
    unless predicate enchantment-continuum:burst/infinity \
    store success score @s enchantment-continuum_tmp1 \
    run function enchantment-continuum:burst/arrow_consume with storage enchantment-continuum:tmp "burst"."item"
execute \
    if score @s enchantment-continuum_tmp1 matches 0 \
    unless predicate enchantment-continuum:burst/infinity \
    run return run function enchantment-continuum:burst/shot_stop
$execute \
    store result score @s enchantment-continuum_tmp3 \
    run data get storage enchantment-continuum:player_data "$(UUID)"."burst"."spectral"
$data modify storage enchantment-continuum:tmp "burst"."arrow" set from storage enchantment-continuum:player_data "$(UUID)"."burst"."arrow"
data modify storage enchantment-continuum:tmp "burst"."Rotation" set from entity @s "Rotation"
data modify storage enchantment-continuum:tmp burst.Rotation[0] set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"enchantment-continuum:tmp","path":"burst.Rotation[0]","fallback":0},-1]}
data modify storage enchantment-continuum:tmp burst.Rotation[1] set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"enchantment-continuum:tmp","path":"burst.Rotation[1]","fallback":0},-1]}
function enchantment-continuum:burst/summon_arrow with storage enchantment-continuum:tmp "burst"
function enchantment-continuum:burst/update_unit_vector.
data modify storage enchantment-continuum:tmp burst."player_motion" set from entity @s "Motion"
$data modify storage enchantment-continuum:tmp "burst"."magnitude" set from storage enchantment-continuum:player_data "$(UUID)"."burst"."magnitude"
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
$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."count" set compute default float \
    {\
        "type":"minecraft:sub",\
        "left":{\
            "type":"minecraft:storage",\
            "storage":"enchantment-continuum:player_data",\
            "path":"'$(UUID)'.'burst'.'count'",\
            "fallback":0\
        },\
        "right":1\
    }
$execute \
    store result score @s enchantment-continuum_tmp3 \
    run data get storage enchantment-continuum:player_data "$(UUID)"."burst"."count"
execute if score @s enchantment-continuum_tmp3 matches ..0 run function enchantment-continuum:burst/shot_stop
$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."cooldown" set from storage enchantment-continuum:resource "burst_shot_cooldown"
playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 1 1.2
tag @s[gamemode=!creative,gamemode=!spectator] add enchantment-continuum_burst_durability