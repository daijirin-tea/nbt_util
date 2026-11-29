data modify storage nbt_util: w.data.output set value {}

# さらにもう一回エスケープしてからマクロで結合する
data modify entity @s text set value {nbt:"w.data.input.text[1]",storage:"nbt_util:",plain:1b}
data modify storage nbt_util: w.data.double_escaped_string set from entity @s text.extra[1]
function nbt_util:stringify/remove_pretty_print/string/join with storage nbt_util: w.data

data modify storage nbt_util: w.data.output.remaining set from storage nbt_util: w.data.input.text
data remove storage nbt_util: w.data.output.remaining[0]
data remove storage nbt_util: w.data.output.remaining[0]
data remove storage nbt_util: w.data.output.remaining[0]