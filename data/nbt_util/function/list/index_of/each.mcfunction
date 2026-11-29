execute unless data storage nbt_util: w.data.list[0] run return 1

scoreboard players add $nbt_util nbt_util.index 1

execute store success score $nbt_util nbt_util.success run data modify storage nbt_util: w.data.list[0] set from storage nbt_util: w.data.input.value
execute if score $nbt_util nbt_util.success matches 0 run return run \
    execute store result storage nbt_util: w.data.output int 1 run scoreboard players get $nbt_util nbt_util.index

data remove storage nbt_util: w.data.list[0]
function nbt_util:list/index_of/each