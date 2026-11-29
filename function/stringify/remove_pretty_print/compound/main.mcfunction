#> nbt_util:stringify/remove_pretty_print/compound/main
#
# 内部, text_displayとして
# リストの中身をstringifyして返します
#
# @input storage nbt_util: frames[-1].input: {nbt:any,text:text} - textは基本的には`string[]`
# @output storage nbt_util: frames[-1].output: {result:string,remaining:text}

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input
data modify storage nbt_util: w.data.entity_text set from entity @s text

# 初期化
data modify storage nbt_util: w.data.text set from storage nbt_util: w.data.input.text
data modify storage nbt_util: w.data.nbt set from storage nbt_util: w.data.input.nbt
data modify storage nbt_util: w.data.result_list set value ["{"]

# ["{", <...>, "}"]の最初の`{`を削除
data remove storage nbt_util: w.data.text[0]

# 各要素
data remove storage nbt_util: w.data.text_first
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
execute unless data storage nbt_util: w.data{text_first:"}"} run function nbt_util:stringify/remove_pretty_print/compound/loop

# join
function nbt_util:__frame__/store
data modify storage nbt_util: temp set from storage nbt_util: w
data modify storage nbt_util: w set value {}
data modify storage nbt_util: w.input set from storage nbt_util: temp.data.result_list
data modify storage nbt_util: w.input append value "}"
data modify storage nbt_util: frames append from storage nbt_util: w
function nbt_util:string/join/main
data modify storage nbt_util: temp set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
function nbt_util:__frame__/load

# 出力結果の代入、temp削除
data modify storage nbt_util: w.data.output.result set from storage nbt_util: temp.output
data modify storage nbt_util: temp set value {}

# remainingの調整
data remove storage nbt_util: w.data.text[0]
data modify storage nbt_util: w.data.output.remaining set from storage nbt_util: w.data.text

data modify entity @s text set from storage nbt_util: w.data.entity_text
data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output