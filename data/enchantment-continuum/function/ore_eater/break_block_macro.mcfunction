$execute store result score @s enchantment-continuum_tmp3 run data get storage enchantment-continuum:player_data "$(UUID)"."ore_eater"."enabled"
$data modify storage enchantment-continuum:tmp "ore_eater"."UUID" set value "$(UUID)"
execute if score @s enchantment-continuum_tmp3 matches 1 run function enchantment-continuum:ore_eater/counter_set with storage enchantment-continuum:tmp "ore_eater"