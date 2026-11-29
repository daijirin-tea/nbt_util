data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.input.text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.input.text[1]
data modify storage nbt_util: w.data.text_third set from storage nbt_util: w.data.input.text[2]

execute if data storage nbt_util: w.data{text_first:"\""} run return run function nbt_util:stringify/remove_pretty_print/string
execute if data storage nbt_util: w.data{text_first:"'"} run return run function nbt_util:stringify/remove_pretty_print/string
execute if data storage nbt_util: w.data{text_first:"{"} run return run function nbt_util:stringify/remove_pretty_print/compound
execute if data storage nbt_util: w.data{text_first:"[",text_second:"B"} run return run function nbt_util:stringify/remove_pretty_print/byte_array
execute if data storage nbt_util: w.data{text_first:"[",text_second:"I"} run return run function nbt_util:stringify/remove_pretty_print/int_array
execute if data storage nbt_util: w.data{text_first:"[",text_second:"L"} run return run function nbt_util:stringify/remove_pretty_print/long_array
execute if data storage nbt_util: w.data{text_first:"["} run return run function nbt_util:stringify/remove_pretty_print/list
function nbt_util:stringify/remove_pretty_print/numbers