$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."magnitude" set from storage enchantment-continuum:tmp "burst"."magnitude"
$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."arrow" set from entity @s
$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."spectral" set from storage enchantment-continuum:tmp "burst"."spectral"
$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."count" set from storage enchantment-continuum:tmp "burst"."level"
$data modify storage enchantment-continuum:player_data "$(UUID)"."burst"."cooldown" set compute default float \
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