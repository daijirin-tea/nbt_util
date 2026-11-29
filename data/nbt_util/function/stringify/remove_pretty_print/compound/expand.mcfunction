$data modify entity @s text set value {nbt:$(quoted_key_path_first)$(quoted_key_path_second)$(quoted_key_path_third),storage:"nbt_util:",plain:1b}
data modify storage nbt_util: w.data.child_text set from entity @s text.extra

# 要素をstringify
function nbt_util:__frame__/store
data modify storage nbt_util: temp set from storage nbt_util: w
data modify storage nbt_util: w set value {input:{}}
$data modify storage nbt_util: w.input.nbt set from storage nbt_util: temp.data.nbt.$(key_first)$(key_second)$(key_third)
data modify storage nbt_util: w.input.text set from storage nbt_util: temp.data.child_text
data modify storage nbt_util: frames append from storage nbt_util: w
function nbt_util:stringify/remove_pretty_print/main
data modify storage nbt_util: temp set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
function nbt_util:__frame__/load

# 出力結果の代入、temp削除
data modify storage nbt_util: w.data.child_string set from storage nbt_util: temp.output.result
data modify storage nbt_util: temp set value {}

# ["[", "<...>", "]"]
data remove storage nbt_util: w.data.text[0]
data remove storage nbt_util: w.data.text[0]
data remove storage nbt_util: w.data.text[0]