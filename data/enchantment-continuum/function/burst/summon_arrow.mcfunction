$execute \
    if score @s enchantment-continuum_tmp3 matches 1 \
    anchored eyes \
    run summon minecraft:spectral_arrow ^ ^ ^ {"Owner":$(UUID),"LeftOwner":false,"Tags":["enchantment-continuum_burst_children_shot"],"crit":true,"Rotation":$(Rotation)}
$execute \
    unless score @s enchantment-continuum_tmp3 matches 1 \
    anchored eyes \
    run summon minecraft:arrow ^ ^ ^ {"Owner":$(UUID),"LeftOwner":false,"Tags":["enchantment-continuum_burst_children_shot"],"crit":true,"Rotation":$(Rotation)}