data modify storage enchantment-continuum:tmp "panning"."chance" set value 0.001953125
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                2\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                2\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~16 ~ ~8 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~16 ~ ~-8 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~-16 ~ ~8 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~-16 ~ ~-8 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~8 ~ ~16 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~8 ~ ~-16 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~-8 ~ ~16 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if biome ~ ~ ~ #minecraft:is_river \
    if biome ~-8 ~ ~-16 #minecraft:is_badlands \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                1.4142135624\
            ]\
        }
execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:flags":{\
                    "is_in_water":true\
                }\
            }\
        } \
    run data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
        {\
            "type":"minecraft:mul",\
            "inputs":[\
                {\
                    "type":"minecraft:storage",\
                    "storage":"enchantment-continuum:tmp",\
                    "path":"panning.chance"\
                },\
                2\
            ]\
        }
data modify storage enchantment-continuum:tmp "panning"."level" set from entity @s "SelectedItem"."components"."minecraft:enchantments"."enchantment-continuum:panning"
data modify storage enchantment-continuum:tmp "panning"."chance" set compute default float \
    {\
        "type":"minecraft:mul",\
        "inputs":[\
            {\
                "type":"minecraft:storage",\
                "storage":"enchantment-continuum:tmp",\
                "path":"panning.chance"\
            },\
            {\
                "type":"minecraft:storage",\
                "storage":"enchantment-continuum:tmp",\
                "path":"panning.level"\
            }\
        ]\
    }

function enchantment-continuum:panning/spawn with storage enchantment-continuum:tmp "panning"