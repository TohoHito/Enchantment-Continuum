$data modify storage enchantment-continuum:player_data "$(UUID)"."slot_observation" set value {"slots":[]}
$data modify storage enchantment-continuum:tmp "slot_observation"."UUID" set value "$(UUID)"
function enchantment-continuum:generic/slot_observation/scan/scan_init_functions

data modify storage enchantment-continuum:tmp "slot_observation"."slot" set value "hotbar"
data modify storage enchantment-continuum:tmp "slot_observation"."index" set value 0
function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"
data modify storage enchantment-continuum:tmp "slot_observation"."slot" set value "inventory"
data modify storage enchantment-continuum:tmp "slot_observation"."index" set value 0
function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"
data modify storage enchantment-continuum:tmp "slot_observation"."slot" set value "weapon"
data modify storage enchantment-continuum:tmp "slot_observation"."index" set value "offhand"
function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"
data modify storage enchantment-continuum:tmp "slot_observation"."slot" set value "armor"
data modify storage enchantment-continuum:tmp "slot_observation"."index" set value "head"
function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"
data modify storage enchantment-continuum:tmp "slot_observation"."slot" set value "armor"
data modify storage enchantment-continuum:tmp "slot_observation"."index" set value "chest"
function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"
data modify storage enchantment-continuum:tmp "slot_observation"."slot" set value "armor"
data modify storage enchantment-continuum:tmp "slot_observation"."index" set value "legs"
function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"
data modify storage enchantment-continuum:tmp "slot_observation"."slot" set value "armor"
data modify storage enchantment-continuum:tmp "slot_observation"."index" set value "feet"
function enchantment-continuum:generic/slot_observation/scan/scan_loop with storage enchantment-continuum:tmp "slot_observation"