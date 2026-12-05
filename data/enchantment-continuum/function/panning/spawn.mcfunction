$execute \
    positioned $(x) $(y) $(z) \
    if predicate {"type":"minecraft:random_chance","chance":$(chance)} \
    run summon minecraft:item ~0.5 ~0.5 ~0.5 \
        {\
            "PickupDelay":10,\
            "Item":{\
                "id":"minecraft:gold_nugget",\
            }\
        }