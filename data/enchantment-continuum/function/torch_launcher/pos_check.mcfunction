data modify storage enchantment-continuum:tmp "torch_launcher"."pos_check"."x" set from entity @s "Pos"[0]
data modify storage enchantment-continuum:tmp "torch_launcher"."pos_check"."y" set from entity @s "Pos"[1]
data modify storage enchantment-continuum:tmp "torch_launcher"."pos_check"."z" set from entity @s "Pos"[2]
execute store success score @s enchantment-continuum_tmp3 run data modify storage enchantment-continuum:tmp "torch_launcher"."pos_check"."x" set from storage enchantment-continuum:tmp "torch_launcher"."marker_pos"."x"
execute if score @s enchantment-continuum_tmp3 matches 0 run function enchantment-continuum:torch_launcher/pos_modify_x
execute store success score @s enchantment-continuum_tmp3 run data modify storage enchantment-continuum:tmp "torch_launcher"."pos_check"."y" set from storage enchantment-continuum:tmp "torch_launcher"."marker_pos"."y"
execute if score @s enchantment-continuum_tmp3 matches 0 run function enchantment-continuum:torch_launcher/pos_modify_y
execute store success score @s enchantment-continuum_tmp3 run data modify storage enchantment-continuum:tmp "torch_launcher"."pos_check"."z" set from storage enchantment-continuum:tmp "torch_launcher"."marker_pos"."z"
execute if score @s enchantment-continuum_tmp3 matches 0 run function enchantment-continuum:torch_launcher/pos_modify_z