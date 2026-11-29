execute unless data storage nbt_util: w.data.list[0] run return 1

data modify storage nbt_util: w.data.element set from storage nbt_util: w.data.list[0]

function nbt_util:list/unique/used_check with storage nbt_util: w.data

data remove storage nbt_util: w.data.list[0]
function nbt_util:list/unique/each