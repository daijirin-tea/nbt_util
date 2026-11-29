# `list_b`が一つだけならそれを返す
execute unless data storage nbt_util: w.data.list_b[1] run return run \
    data modify storage nbt_util: w.data.output set from storage nbt_util: w.data.list_b[0]

# 代入
data modify storage nbt_util: w.data.list_a set from storage nbt_util: w.data.list_b
data modify storage nbt_util: w.data.list_b set value []

# 再帰
function nbt_util:string/join/a_loop