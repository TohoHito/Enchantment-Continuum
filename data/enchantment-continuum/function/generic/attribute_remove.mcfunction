execute if entity @s[tag=enchantment-continuum_juggernaut] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sprinting":true},"minecraft:type_specific/player":{"food":{"level":{"min":6}}}}} run function enchantment-continuum:juggernaut/remove
execute if entity @s[tag=enchantment-continuum_juggernaut] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"slots":{"armor.chest":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:juggernaut"}]}}}}} run function enchantment-continuum:juggernaut/remove
execute if entity @s[tag=enchantment-continuum_karate] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"slots":{"weapon.mainhand":{"items":"minecraft:air"}}}} run function enchantment-continuum:karate/reset
execute if entity @s[tag=enchantment-continuum_karate] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"slots":{"armor.head":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:karate"}]}}}}} run function enchantment-continuum:karate/reset
execute if entity @s[tag=enchantment-continuum_quick_draw_attribute_set] run function enchantment-continuum:quick_draw/attribute_time_tick
execute if entity @s[tag=enchantment-continuum_quick_draw_selected] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"slots":{"weapon.mainhand":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:quick_draw"}]}}}}} run function enchantment-continuum:quick_draw/deselect
execute if entity @s[tag=enchantment-continuum_kiting] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sprinting":false},"minecraft:type_specific/player":{"input":{"backward":true},"food":{"level":{min:7}}},"slots":{"weapon.*":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:kiting"}]}}}}} run function enchantment-continuum:kiting/remove
execute if entity @s[tag=enchantment-continuum_charging] run function enchantment-continuum:charging/charged_time
execute if entity @s[tag=enchantment-continuum_smash] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_on_ground":true}}} run function enchantment-continuum:smash/reset
execute if entity @s[tag=enchantment-continuum_bracing] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true,"is_on_ground":true}}} run function enchantment-continuum:bracing/remove
execute if entity @s[tag=enchantment-continuum_blinder] run function enchantment-continuum:blinder/tick
execute if entity @s[tag=enchantment-continuum_armor_buster] run function enchantment-continuum:armor_buster/tick
execute if entity @s[tag=enchantment-continuum_sacrifice_tick,tag=enchantment-continuum_sacrifice_totem_tick] run advancement grant @s only enchantment-continuum:enchantment-continuum/sacrifice
execute if entity @s[tag=enchantment-continuum_ender_escape_attribute] run function enchantment-continuum:ender_escape/tick
execute if entity @s[tag=enchantment-continuum_grilling_skin_attribute] run function enchantment-continuum:grilling_skin/remove_attribute
execute if entity @s[tag=enchantment-continuum_pollution_curse_polluted_water] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:flags":{"is_in_water":true},"minecraft:location":{"biomes":"enchantment-continuum:polluted"}}} run function enchantment-continuum:pollution_curse/polluted_water_remove
execute if entity @s[tag=enchantment-continuum_pollution_curse_polluted_water,gamemode=creative] run function enchantment-continuum:pollution_curse/polluted_water_remove
execute if entity @s[tag=enchantment-continuum_pollution_curse_polluted_water,gamemode=spectator] run function enchantment-continuum:pollution_curse/polluted_water_remove
execute if entity @s[tag=enchantment-continuum_pollution_curse_polluted_air] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:location":{"biomes":"enchantment-continuum:polluted"}}} run function enchantment-continuum:pollution_curse/pollution_remove
execute if entity @s[tag=enchantment-continuum_pollution_curse_polluted_air,gamemode=creative] run function enchantment-continuum:pollution_curse/pollution_remove
execute if entity @s[tag=enchantment-continuum_pollution_curse_polluted_air,gamemode=spectator] run function enchantment-continuum:pollution_curse/pollution_remove
execute if entity @s[tag=enchantment-continuum_burst_shot] unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:slots":{"weapon.*":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:burst"}]}}}}} run function enchantment-continuum:burst/shot_stop
tag @s remove enchantment-continuum_sacrifice_tick
tag @s remove enchantment-continuum_sacrifice_totem_tick
execute if entity @s[\
    tag=!enchantment-continuum_juggernaut,\
    tag=!enchantment-continuum_karate,\
    tag=!enchantment-continuum_quick_draw_selected,\
    tag=!enchantment-continuum_quick_draw_attribute_set,\
    tag=!enchantment-continuum_kiting,\
    tag=!enchantment-continuum_charging,\
    tag=!enchantment-continuum_smash,\
    tag=!enchantment-continuum_bracing,\
    tag=!enchantment-continuum_blinder,\
    tag=!enchantment-continuum_armor_buster,\
    tag=!enchantment-continuum_ender_escape_attribute,\
    tag=!enchantment-continuum_grilling_skin_attribute,\
    tag=!enchantment-continuum_pollution_curse_polluted_water,\
    tag=!enchantment-continuum_pollution_curse_polluted_air,\
    tag=!enchantment-continuum_burst_shot\
] run \
    tag @s remove enchantment-continuum_attribute_set