tag @s add enchantment-continuum_adit_execute_player
data modify storage enchantment-continuum:tmp "adit"."item" set from entity @s "SelectedItem"."id"
data modify storage enchantment-continuum:tmp "adit"."enchantments" set from entity @s "SelectedItem"."components"."minecraft:enchantments"
execute if data entity @s "SelectedItem"."components"."minecraft:tool" run data modify storage enchantment-continuum:tmp "adit"."tool" set from entity @s "SelectedItem"."components"."minecraft:tool"
execute unless data entity @s "SelectedItem"."components"."minecraft:tool" run data modify storage enchantment-continuum:tmp "adit"."tool" set value {"rules":[],"damage_per_block":1}
data modify storage enchantment-continuum:tmp "adit"."has_tool" set value 0
execute if data entity @s "SelectedItem"."components"."minecraft:tool" run data modify storage enchantment-continuum:tmp "adit"."has_tool" set value 1
data modify storage enchantment-continuum:tmp "adit"."UUID" set from entity @s "UUID"