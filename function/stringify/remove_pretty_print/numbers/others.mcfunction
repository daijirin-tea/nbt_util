$data modify storage nbt_util: w.data.output.result set value "$(text_first)$(text_second)"
data modify storage nbt_util: w.data.output.remaining set from storage nbt_util: w.data.input.text
data remove storage nbt_util: w.data.output.remaining[0]
data remove storage nbt_util: w.data.output.remaining[0]