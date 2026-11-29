#> nbt_util:type/of/main
#
# コンパウンドのプロパティのリストを取得します
#
# @input storage nbt_util: frames[-1].input: compound
# @output storage nbt_util: frames[-1].output: "byte" | "short" | "int" | "long" | "float" | "double" | "string" | "byte_array" | "int_array" | "long_array" | "list" | "compound"

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

function nbt_util:type/of/check

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output