# listで各要素の前につくことのある空文字を削除
data remove storage nbt_util: w.data.text_first
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
execute if data storage nbt_util: w.data{text_first:""} run data remove storage nbt_util: w.data.text[0]

data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.text[1]

# 初期化
data modify storage nbt_util: w.data.child_string set value ""

# 各要素をstringify、NBTから削除
function nbt_util:stringify/remove_pretty_print/list/each_item
data remove storage nbt_util: w.data.nbt[0]

data modify storage nbt_util: w.data.result_list append from storage nbt_util: w.data.child_string
data modify storage nbt_util: w.data.result_list append value ","

# [",", " "]を削除
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.text[1]
execute if data storage nbt_util: w.data{text_first:","} run data remove storage nbt_util: w.data.text[0]
execute if data storage nbt_util: w.data{text_second:" "} run data remove storage nbt_util: w.data.text[0]

# 再帰
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
execute unless data storage nbt_util: w.data{text_first:"]"} run return run function nbt_util:stringify/remove_pretty_print/list/loop

# 最後の要素だったらカンマを削除
data remove storage nbt_util: w.data.result_list[-1]