item modify entity @s weapon.mainhand \
    {"type":"minecraft:set_enchantments","enchantments":{"enchantment-continuum:evolve":1},"add":false}
item modify entity @s weapon.mainhand enchantment-continuum:evolve/exp_reset
item modify entity @s weapon.mainhand enchantment-continuum:evolve/level_reset
$data modify storage enchantment-continuum:data "evolve"."state"."$(id)"."alive" set value 1