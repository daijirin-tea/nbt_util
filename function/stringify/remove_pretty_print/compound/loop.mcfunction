# 各キーの前につくことのある空文字を削除
data remove storage nbt_util: w.data.text_first
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
execute if data storage nbt_util: w.data{text_first:""} run data remove storage nbt_util: w.data.text[0]

# キー部分
# 初期化
data modify storage nbt_util: w.data.key_first set value ""
data modify storage nbt_util: w.data.key_second set value ""
data modify storage nbt_util: w.data.key_third set value ""
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]

# クオーテーションありの場合は、`{text:"'",extra:["aa\"aa","'"]}`のように渡される
execute if data storage nbt_util: w.data.text_first{} run data modify storage nbt_util: w.data.key_first set from storage nbt_util: w.data.text_first.text
execute if data storage nbt_util: w.data.text_first{} run data modify storage nbt_util: w.data.key_second set from storage nbt_util: w.data.text_first.extra[0]
execute if data storage nbt_util: w.data.text_first{} run data modify storage nbt_util: w.data.key_third set from storage nbt_util: w.data.text_first.extra[1]
execute if data storage nbt_util: w.data.text_first{} run data remove storage nbt_util: w.data.text[0]

# クオーテーションなし
execute unless data storage nbt_util: w.data.text_first{} run data modify storage nbt_util: w.data.key_first set from storage nbt_util: w.data.text_first
execute unless data storage nbt_util: w.data.text_first{} run data remove storage nbt_util: w.data.text[0]

# キーをresult_listに追加
execute unless data storage nbt_util: w.data{key_first:""} run data modify storage nbt_util: w.data.result_list append from storage nbt_util: w.data.key_first
execute unless data storage nbt_util: w.data{key_second:""} run data modify storage nbt_util: w.data.result_list append from storage nbt_util: w.data.key_second
execute unless data storage nbt_util: w.data{key_third:""} run data modify storage nbt_util: w.data.result_list append from storage nbt_util: w.data.key_third

# [":", " ",""]の処理
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.text[1]
data modify storage nbt_util: w.data.text_third set from storage nbt_util: w.data.text[2]
execute if data storage nbt_util: w.data{text_first:":"} run data modify storage nbt_util: w.data.result_list append value ":"
execute if data storage nbt_util: w.data{text_first:":"} run data remove storage nbt_util: w.data.text[0]
execute if data storage nbt_util: w.data{text_second:" "} run data remove storage nbt_util: w.data.text[0]
execute if data storage nbt_util: w.data{text_third:""} run data remove storage nbt_util: w.data.text[0]

# 値部分
# 初期化
data modify storage nbt_util: w.data.child_string set value ""

# 各要素をstringify
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.text[1]
function nbt_util:stringify/remove_pretty_print/compound/each_item with storage nbt_util: w.data

data modify storage nbt_util: w.data.result_list append from storage nbt_util: w.data.child_string
data modify storage nbt_util: w.data.result_list append value ","

# [",", " "]を削除
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
data modify storage nbt_util: w.data.text_second set from storage nbt_util: w.data.text[1]
execute if data storage nbt_util: w.data{text_first:","} run data remove storage nbt_util: w.data.text[0]
execute if data storage nbt_util: w.data{text_second:" "} run data remove storage nbt_util: w.data.text[0]

# 再帰
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]
execute unless data storage nbt_util: w.data{text_first:"}"} run return run function nbt_util:stringify/remove_pretty_print/compound/loop

# 最後の要素だったらカンマを削除
data remove storage nbt_util: w.data.result_list[-1]