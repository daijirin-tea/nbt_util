# マクロを使用するためw.data直下に置く
data modify storage nbt_util: w.data.result set value "[B;"

data modify storage nbt_util: w.data.byte_array_nbt set from storage nbt_util: w.data.input.nbt
data modify storage nbt_util: w.data.byte_array_text set from storage nbt_util: w.data.input.text
data remove storage nbt_util: w.data.output.remaining

# ["[", "B", ";", " ", <...>]
data remove storage nbt_util: w.data.byte_array_text[0]
data remove storage nbt_util: w.data.byte_array_text[0]
data remove storage nbt_util: w.data.byte_array_text[0]
data remove storage nbt_util: w.data.byte_array_text[0]

# 中身
function nbt_util:stringify/remove_pretty_print/byte_array/each

# remainingを変更
execute unless data storage nbt_util: w.data.output.remaining run data remove storage nbt_util: w.data.byte_array_text[0]
execute unless data storage nbt_util: w.data.output.remaining run data modify storage nbt_util: w.data.output.remaining set from storage nbt_util: w.data.byte_array_text

# ]
function nbt_util:stringify/remove_pretty_print/byte_array/close with storage nbt_util: w.data

data modify storage nbt_util: w.data.output.result set from storage nbt_util: w.data.result