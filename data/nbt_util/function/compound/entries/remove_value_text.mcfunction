# 値の前にあることがある空文字を削除
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
execute if data storage nbt_util: w.data{text_first:""} run data remove storage nbt_util: w.data.text[0]

# depth:0の`,`やでreturn
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
execute if score $nbt_util nbt_util.depth matches 0 if data storage nbt_util: w.data{text_first:","} run return 1

data remove storage nbt_util: w.data.text_first
data remove storage nbt_util: w.data.text_second
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.text[1]

# `<...>`
execute if data storage nbt_util: w.data{text_first:"<...>"} run return run function nbt_util:compound/entries/remove_value_text/remove_1

# `"`, `'`
execute if data storage nbt_util: w.data{text_first:"\""} run return run function nbt_util:compound/entries/remove_value_text/remove_3
execute if data storage nbt_util: w.data{text_first:"'"} run return run function nbt_util:compound/entries/remove_value_text/remove_3

# `{`, `[B; `, `[`
execute if data storage nbt_util: w.data{text_first:"{"} run return run function nbt_util:compound/entries/remove_value_text/depth_add
execute if data storage nbt_util: w.data{text_first:"[",text_second:"B"} run return run function nbt_util:compound/entries/remove_value_text/array_depth_add
execute if data storage nbt_util: w.data{text_first:"[",text_second:"I"} run return run function nbt_util:compound/entries/remove_value_text/array_depth_add
execute if data storage nbt_util: w.data{text_first:"[",text_second:"L"} run return run function nbt_util:compound/entries/remove_value_text/array_depth_add
execute if data storage nbt_util: w.data{text_first:"["} run return run function nbt_util:compound/entries/remove_value_text/depth_add

# `}`, `]`
execute if data storage nbt_util: w.data{text_first:"}"} run return run function nbt_util:compound/entries/remove_value_text/depth_remove
execute if data storage nbt_util: w.data{text_first:"]"} run return run function nbt_util:compound/entries/remove_value_text/depth_remove

# 数値
data remove storage nbt_util: w.data.text[0]
execute \
    unless data storage nbt_util: w.data{text_second:"b"} \
    unless data storage nbt_util: w.data{text_second:"B"} \
    unless data storage nbt_util: w.data{text_second:"s"} \
    unless data storage nbt_util: w.data{text_second:"L"} \
    unless data storage nbt_util: w.data{text_second:"f"} \
    unless data storage nbt_util: w.data{text_second:"d"} run \
    return run \
    execute unless score $nbt_util nbt_util.depth matches 0 run function nbt_util:compound/entries/remove_value_text

data remove storage nbt_util: w.data.text[0]
execute unless score $nbt_util nbt_util.depth matches 0 run function nbt_util:compound/entries/remove_value_text