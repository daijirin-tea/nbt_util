# ["<...>", "]"]
data remove storage nbt_util: w.data.byte_array_text[0]
data remove storage nbt_util: w.data.byte_array_text[0]

# remainingを変更
execute unless data storage nbt_util: w.data.output.remaining run data modify storage nbt_util: w.data.output.remaining set from storage nbt_util: w.data.byte_array_text

data modify entity @s text set value {nbt:"w.data.byte_array_nbt",storage:"nbt_util:",plain:1b}
# -> {extra:["[", "B", ";", " ", <...>, "]"],text:""}

data modify storage nbt_util: w.data.byte_array_text set from entity @s text.extra
data remove storage nbt_util: w.data.byte_array_text[0]
data remove storage nbt_util: w.data.byte_array_text[0]
data remove storage nbt_util: w.data.byte_array_text[0]
data remove storage nbt_util: w.data.byte_array_text[0]

function nbt_util:stringify/remove_pretty_print/byte_array/each