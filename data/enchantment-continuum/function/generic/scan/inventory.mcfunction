$data merge storage enchantment-continuum:tmp {"scan":{"predicate":$(predicate),"predicate_not":$(predicate_not)}}
execute store result storage enchantment-continuum:tmp "scan"."index" int 1 run scoreboard players get @s enchantment-continuum_tmp1
execute store success score @s enchantment-continuum_tmp3 run function enchantment-continuum:generic/scan/inventory_macro with storage enchantment-continuum:tmp "scan"
execute if score @s enchantment-continuum_tmp3 matches 1 run return 0
execute if score @s enchantment-continuum_tmp1 matches 26.. run return fail
scoreboard players add @s enchantment-continuum_tmp1 1
$function enchantment-continuum:generic/scan/inventory {"predicate":$(predicate),"predicate_not":$(predicate_not)}