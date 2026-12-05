$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "weapon.offhand":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s weapon.offhand \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "weapon.mainhand":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s weapon.mainhand \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.0":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.0 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.1":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.1 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.6":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.6 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.3":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.6 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.4":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.4 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.5":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.5 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.6":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.6 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.6":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.6 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.7":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.7 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "hotbar.8":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s hotbar.8 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.0":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.0 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.1":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.1 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.2":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.2 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.3":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.3 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.4":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.4 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.5":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.5 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.6":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.6 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.7":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.7 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.8":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.8 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.9":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.9 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.10":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.10 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.11":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.11 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.12":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.12 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.13":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.13 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.14":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.14 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.15":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.15 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.16":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.16 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.17":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.17 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.18":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.18 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.19":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.19 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.20":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.20 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.21":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.21 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.22":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.22 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.23":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.23 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.24":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.24 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.25":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.25 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
$execute \
    if predicate \
        {\
            "type":"minecraft:entity_properties",\
            "entity":"this",\
            "predicate":{\
                "minecraft:slots":{\
                    "inventory.26":{\
                        "components":$(components),\
                        "items":"$(id)"\
                    }\
                }\
            }\
        } \
    run return \
    run item modify entity @s inventory.26 \
        {\
            "type":"set_count",\
            "count":-1,\
            "add":true\
        }
return fail