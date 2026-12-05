$execute as @a[nbt={"UUID":$(UUID)}] at @s run function enchantment-continuum:felling/remove_attribute
$data remove storage enchantment-continuum:data "felling"."tasks"."$(task_id)"
kill @s