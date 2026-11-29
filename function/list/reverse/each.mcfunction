execute unless data storage nbt_util: w.data.list[0] run return 1

data modify storage nbt_util: w.data.output prepend from storage nbt_util: w.data.list[0]
data remove storage nbt_util: w.data.list[0]

function nbt_util:list/reverse/each