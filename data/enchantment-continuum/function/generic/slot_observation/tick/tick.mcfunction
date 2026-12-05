$data merge storage enchantment-continuum:tmp {"$(UUID)":{"slot_observation":{"count":0}}}
$function enchantment-continuum:generic/slot_observation/tick/slot_and_index_set {"UUID":"$(UUID)","count":0}
scoreboard players set @s enchantment-continuum_tmp1 0
function enchantment-continuum:generic/slot_observation/tick/loop with storage enchantment-continuum:tmp "slot_observation"
execute if score @s enchantment-continuum_tmp1 matches 0 run function enchantment-continuum:generic/slot_observation/tag_remove