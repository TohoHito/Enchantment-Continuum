scoreboard players set @s enchantment-continuum_tmp1 0
data remove storage enchantment-continuum:tmp "scan"
$execute store success score @s enchantment-continuum_tmp3 run function enchantment-continuum:generic/scan/hotbar {"predicate":$(predicate),"predicate_not":$(predicate_not)}
execute if score @s enchantment-continuum_tmp3 matches 1 run return 0
scoreboard players set @s enchantment-continuum_tmp1 0
$execute store success score @s enchantment-continuum_tmp3 run function enchantment-continuum:generic/scan/inventory {"predicate":$(predicate),"predicate_not":$(predicate_not)}
execute if score @s enchantment-continuum_tmp3 matches 1 run return 0
$function enchantment-continuum:generic/scan/other_slot {"predicate":$(predicate),"predicate_not":$(predicate_not)}
execute if score @s enchantment-continuum_tmp3 matches 0 run return fail