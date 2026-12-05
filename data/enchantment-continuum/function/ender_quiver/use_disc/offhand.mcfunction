execute \
    if data entity @s "equipment"."offhand" \
    run function enchantment-continuum:ender_quiver/use_disc/stash_offhand with storage enchantment-continuum:tmp "ender_quiver"
$execute \
    unless data entity @s "equipment"."offhand" \
    run data modify storage enchantment-continuum:player_data "$(UUID)"."ender_quiver"."stashed_item" set value {}
$function enchantment-continuum:ender_quiver/arrow_pick/offhand {"UUID":$(UUID)}
data modify storage enchantment-continuum:tmp "ender_quiver"."id" set from entity @s "SelectedItem"."components"."minecraft:custom_data"."enchantment-continuum"."ender_quiver"."id"
data modify storage enchantment-continuum:tmp "ender_quiver"."hand" set value "offhand"
function enchantment-continuum:ender_quiver/disc_to_bows with storage enchantment-continuum:tmp "ender_quiver"