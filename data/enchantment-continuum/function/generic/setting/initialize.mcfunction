data merge storage enchantment-continuum:resource \
    {\
        "evolve_exp_list":[32,32,64,64,128,128,256,256,512],\
        "felling_limit":2048,\
        "ender_escape_attempt_time":16,\
        "pollution_curse_grower_max_length":30,\
        "burst_shot_cooldown":2\
    }
tellraw @a {"translate":"commands.enchantment-continuum.initialize","fallback":"Enchantment Continuum initializztion successful"}