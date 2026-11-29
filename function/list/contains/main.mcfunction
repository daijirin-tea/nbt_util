#> nbt_util:list/contains/main
#
# 配列にその要素があるかどうかを判断します
#
# @input storage nbt_util: frames[-1].input: {list:list,value:any}
# @output storage nbt_util: frames[-1].output: 0b | 1b

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

data modify storage nbt_util: w.data.list set from storage nbt_util: w.data.input.list
data modify storage nbt_util: w.data.output set value 0b
function nbt_util:list/contains/each

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output