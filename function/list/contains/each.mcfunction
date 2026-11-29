execute unless data storage nbt_util: w.data.list[0] run return 1

execute store success score $nbt_util nbt_util.success run data modify storage nbt_util: w.data.list[0] set from storage nbt_util: w.data.input.value
execute if score $nbt_util nbt_util.success matches 0 run return run data modify storage nbt_util: w.data.output set value 1b

data remove storage nbt_util: w.data.list[0]
function nbt_util:list/contains/each