#> nbt_util:stringify/remove_pretty_print/main
#
# 内部, text_displayとして
# テキストコンポーネントから取得できるNBTなどにあるプリティプリントを削除します
#
# @input storage nbt_util: frames[-1].input: {nbt:any,text:text} - textは基本的には`string[]`
# @output storage nbt_util: frames[-1].output: {result:string,remaining:text}

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input
data modify storage nbt_util: w.data.entity_text set from entity @s text

function nbt_util:stringify/remove_pretty_print/check_type

data modify entity @s text set from storage nbt_util: w.data.entity_text
data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output