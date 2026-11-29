#> nbt_util:string/starts_with/main
#
# 文字列の先頭が一致するかを判断します
#
# @input storage nbt_util: frames[-1].input: {string:string,prefix:string}
# @output storage nbt_util: frames[-1].output: 0b | 1b

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

function nbt_util:string/starts_with/check

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output