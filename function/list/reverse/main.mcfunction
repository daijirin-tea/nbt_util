#> nbt_util:list/reverse/main
#
# 配列を反転させます
#
# @input storage nbt_util: frames[-1].input: list
# @output storage nbt_util: frames[-1].output: list

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

data modify storage nbt_util: w.data.list set from storage nbt_util: w.data.input
data modify storage nbt_util: w.data.output set value []
function nbt_util:list/reverse/each

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output