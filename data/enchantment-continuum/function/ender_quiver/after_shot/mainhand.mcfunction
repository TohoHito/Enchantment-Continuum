$data modify storage enchantment-continuum:tmp "ender_quiver"."ender_chest_slot" set from storage enchantment-continuum:player_data "$(UUID)"."ender_quiver"."ender_chest_slot"
$data modify storage enchantment-continuum:tmp "ender_quiver"."stashed_item" set from storage enchantment-continuum:player_data "$(UUID)"."ender_quiver"."stashed_item"
data modify storage enchantment-continuum:tmp "ender_quiver"."arrow_item_id" set from entity @s "equipment"."offhand"."id"
execute \
    if data entity @s "equipment"."offhand"."components" \
    run data modify storage enchantment-continuum:tmp "ender_quiver"."arrow_item_components" set from entity @s "equipment"."offhand"."components"
execute \
    unless data entity @s "equipment"."offhand"."components" \
    run data modify storage enchantment-continuum:tmp "ender_quiver"."arrow_item_components" set value {}
data remove storage enchantment-continuum:tmp "ender_quiver"."arrow_item_components"."minecraft:custom_data"."enchantment-continuum"
data modify storage enchantment-continuum:tmp "empty" set value {}
execute \
    store success score @s enchantment-continuum_tmp1 \
    run data modify storage enchantment-continuum:tmp "empty" set from storage enchantment-continuum:tmp "ender_quiver"."arrow_item_components"."minecraft:custom_data"
execute \
    if score @s enchantment-continuum_tmp1 matches 0 \
    run data remove storage enchantment-continuum:tmp "ender_quiver"."arrow_item_components"."minecraft:custom_data"
data remove storage enchantment-continuum:tmp "empty"
execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "weapon.offhand":{\
                        "items":"#minecraft:arrows",\
                        "predicates":{\
                            "minecraft:custom_data":{\
                                "enchantment-continuum":{\
                                    "ender_quiver_arrow":{\
                                        "picked_arrow":1\
                                    }\
                                }\
                            }\
                        }\
                    }\
                }\
            }\
        } \
    run function enchantment-continuum:ender_quiver/after_shot/mainhand_arrow_and_stash_return with storage enchantment-continuum:tmp "ender_quiver"
summon minecraft:armor_stand ~ ~ ~ {"Tags":[enchantment-continuum_ender_quiver_stash_return],"Marker":true,"Invisible":true}
data modify storage enchantment-continuum:tmp "empty" set value {}
execute \
    store success score @s enchantment-continuum_tmp1 \
    run data modify storage enchantment-continuum:tmp "empty" set from storage enchantment-continuum:tmp "ender_quiver"."stashed_item"
execute \
    if score @s enchantment-continuum_tmp1 matches 1 \
    run data modify entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_stash_return] "equipment"."mainhand" set from storage enchantment-continuum:tmp "ender_quiver"."stashed_item"
execute \
    if score @s enchantment-continuum_tmp1 matches 0 \
    run data remove entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_stash_return] "equipment"."mainhand"
data remove storage enchantment-continuum:tmp "empty"
item replace entity @s[tag=enchantment-continuum_ender_quiver_stashed] weapon.offhand from entity @n[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_stash_return] weapon.mainhand
kill @e[type=minecraft:armor_stand,tag=enchantment-continuum_ender_quiver_stash_return]
tag @s remove enchantment-continuum_ender_quiver_stashed