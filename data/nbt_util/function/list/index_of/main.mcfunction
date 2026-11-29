#> nbt_util:list/index_of/main
#
# 配列の中にその要素のインデックス(ない場合は-1)を返します
#
# @input storage nbt_util: frames[-1].input: {list:list,value:any}
# @output storage nbt_util: frames[-1].output: int

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

data modify storage nbt_util: w.data.list set from storage nbt_util: w.data.input.list
data modify storage nbt_util: w.data.output set value -1
scoreboard players set $nbt_util nbt_util.index -1
function nbt_util:list/index_of/each

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output