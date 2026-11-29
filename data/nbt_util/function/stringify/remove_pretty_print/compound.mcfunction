data modify storage nbt_util: w.data.compound_nbt set from storage nbt_util: w.data.input.nbt
data modify storage nbt_util: w.data.compound_text set from storage nbt_util: w.data.input.text

# ネストがあるのでframeを使う
function nbt_util:__frame__/store
data modify storage nbt_util: temp set from storage nbt_util: w
data modify storage nbt_util: w set value {input:{}}
data modify storage nbt_util: w.input.nbt set from storage nbt_util: temp.data.compound_nbt
data modify storage nbt_util: w.input.text set from storage nbt_util: temp.data.compound_text
data modify storage nbt_util: frames append from storage nbt_util: w
function nbt_util:stringify/remove_pretty_print/compound/main
data modify storage nbt_util: temp set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
function nbt_util:__frame__/load

# 出力結果の代入、temp削除
data modify storage nbt_util: w.data.output.result set from storage nbt_util: temp.output.result
data modify storage nbt_util: w.data.output.remaining set from storage nbt_util: temp.output.remaining
data modify storage nbt_util: temp set value {}