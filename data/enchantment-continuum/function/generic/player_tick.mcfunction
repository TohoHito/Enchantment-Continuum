tag @s remove enchantment-continuum_adit_break
execute if entity @s[scores={enchantment-continuum_death_detect=1..}] run function enchantment-continuum:generic/death_reset
execute if entity @s[scores={enchantment-continuum_bow_charge=1..}] run function enchantment-continuum:generic/bow_charge
execute if entity @s[predicate=enchantment-continuum:generic/has_pickaxe] run function enchantment-continuum:pickaxe_break_detection/tick
execute if entity @s[predicate=enchantment-continuum:generic/has_axe] run function enchantment-continuum:axe_break_detection/tick
execute if entity @s[predicate=enchantment-continuum:generic/has_shovel] run function enchantment-continuum:shovel_break_detection/tick
execute if entity @s[predicate=enchantment-continuum:generic/has_hoes] run function enchantment-continuum:hoe_break_detection/tick
execute if entity @s[predicate=enchantment-continuum:generic/has_shears] run function enchantment-continuum:shears_break_detection/tick
execute \
    if predicate enchantment-continuum:ender_quiver/has_any_tagged_arrow \
    unless predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "weapon.*":{\
                        "predicates":{\
                            "minecraft:enchantments":[\
                                {\
                                    "enchantments":"enchantment-continuum:ender_quiver"\
                                }\
                            ]\
                        }\
                    }\
                }\
            }\
        } \
        run function enchantment-continuum:ender_quiver/item_drop_recovery/remove_arrow_tags
execute \
    if entity @s[tag=enchantment-continuum_ender_quiver_stashed] \
    if predicate \
        {\
            "type":"minecraft:any_of",\
            "terms":[\
                {\
                    "type":"minecraft:inverted",\
                    "term":{\
                        "type":"minecraft:entity_properties",\
                        "entity":"this",\
                        "predicate":{\
                            "minecraft:slots":{\
                                "weapon.*":{\
                                    "predicates":{\
                                        "minecraft:enchantments":[\
                                            {\
                                                "enchantments":"enchantment-continuum:ender_quiver"\
                                            }\
                                        ]\
                                    }\
                                }\
                            }\
                        }\
                    }\
                },\
                "enchantment-continuum:ender_quiver/hand_bows_and_non_arrow"\
            ]\
        } \
    run function enchantment-continuum:ender_quiver/item_drop_recovery/force_unstash with entity @s