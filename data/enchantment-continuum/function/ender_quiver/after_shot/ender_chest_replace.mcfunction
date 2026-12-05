$item modify entity @s $(ender_chest_slot) \
        {\
            "type":"minecraft:set_count",\
            "add":true,\
            "count":1\
        }
$item replace entity @s weapon.$(hand) with minecraft:air