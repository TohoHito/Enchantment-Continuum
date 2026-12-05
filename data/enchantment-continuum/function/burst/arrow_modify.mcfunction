data modify entity @s "Motion" set from storage enchantment-continuum:tmp "burst"."vector"
data modify entity @s "Rotation" set from storage enchantment-continuum:tmp "burst"."Rotation"
data modify entity @s "item" set from storage enchantment-continuum:tmp "burst"."arrow"."item"
data modify entity @s "weapon" set from storage enchantment-continuum:tmp "burst"."arrow"."weapon"
data modify entity @s "pickup" set from storage enchantment-continuum:tmp "burst"."arrow"."pickup"
data merge entity @s \
    {\
        "damage":1\
    }