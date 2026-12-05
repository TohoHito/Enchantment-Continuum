$execute \
    as @a[nbt={"UUID":$(UUID)}] \
    at @s \
    unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"slots":{"weapon.mainhand":{"predicates":{"minecraft:enchantments":[{"enchantments":"enchantment-continuum:felling"}]}}}}} \
    run function enchantment-continuum:felling/felling_cancel with storage enchantment-continuum:tmp "felling"