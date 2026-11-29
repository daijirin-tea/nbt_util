data remove storage nbt_util: w.data.text_first
data remove storage nbt_util: w.data.text_second
data remove storage nbt_util: w.data.text_third
data remove storage nbt_util: w.data.text_fourth
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.long_array_text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.long_array_text[1]
data modify storage nbt_util: w.data.text_third set from storage nbt_util: w.data.long_array_text[2]
data modify storage nbt_util: w.data.text_fourth set from storage nbt_util: w.data.long_array_text[3]

# break
execute if data storage nbt_util: w.data{text_first:"]"} run return 1

# 省略されたら、先頭を除いた配列を再びテキストコンポーネントにして処理を続ける
execute if data storage nbt_util: w.data{text_first:"<...>"} run return run function nbt_util:stringify/remove_pretty_print/long_array/loop

# ["0", "b", ",", " "]
function nbt_util:stringify/remove_pretty_print/long_array/append with storage nbt_util: w.data
execute if data storage nbt_util: w.data{text_third:"]"} run data modify storage nbt_util: w.data.result set string storage nbt_util: w.data.result 0 -1

# 要素の削除
data remove storage nbt_util: w.data.long_array_nbt[0]
data remove storage nbt_util: w.data.long_array_text[0]
data remove storage nbt_util: w.data.long_array_text[0]
execute if data storage nbt_util: w.data{text_third:","} run data remove storage nbt_util: w.data.long_array_text[0]
execute if data storage nbt_util: w.data{text_fourth:" "} run data remove storage nbt_util: w.data.long_array_text[0]

# 再帰
function nbt_util:stringify/remove_pretty_print/long_array/each