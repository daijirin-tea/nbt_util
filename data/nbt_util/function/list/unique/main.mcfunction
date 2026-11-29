#> nbt_util:list/unique/main
#
# 配列の中の重複した要素を削除します
#
# @input storage nbt_util: frames[-1].input: list
# @output storage nbt_util: frames[-1].output: list

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

data modify storage nbt_util: w.data.output set value []
data modify storage nbt_util: w.data.list set from storage nbt_util: w.data.input
data modify storage nbt_util: w.data.used_list set value []
function nbt_util:list/unique/each

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output