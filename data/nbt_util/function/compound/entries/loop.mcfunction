data remove storage nbt_util: w.data.key
data remove storage nbt_util: w.data.assignable_key
data remove storage nbt_util: w.data.value

data remove storage nbt_util: w.data.text_first
data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]

# 要素がないならreturn
execute unless data storage nbt_util: w.data.text_first run return 1

# キーの前につくことがある空文字を削除
execute if data storage nbt_util: w.data{text_first:""} run data remove storage nbt_util: w.data.text[0]

data modify storage nbt_util: w.data.text_first set from storage nbt_util: w.data.text[0]

# クオーテーションがあると`{text:'"',extra:["\\\\",'""']}`、なしだと`"key"`のようになる
execute if data storage nbt_util: w.data.text_first{} run function nbt_util:compound/entries/quoted_key
execute unless data storage nbt_util: w.data.text_first{} run data modify storage nbt_util: w.data.key set from storage nbt_util: w.data.text[0]
execute unless data storage nbt_util: w.data.text_first{} run data modify storage nbt_util: w.data.assignable_key set from storage nbt_util: w.data.text[0]

# キー部分の削除
data remove storage nbt_util: w.data.text[0]

# `[":", " "]`削除
data remove storage nbt_util: w.data.text[0]
data remove storage nbt_util: w.data.text[0]

# 値の取得
function nbt_util:compound/entries/get_value with storage nbt_util: w.data

# 値部分のテキストコンポーネントの削除
scoreboard players set $nbt_util nbt_util.depth 0
function nbt_util:compound/entries/remove_value_text

# `[",", " "]`削除
data remove storage nbt_util: w.data.text[0]
data remove storage nbt_util: w.data.text[0]

# outputに追加
data modify storage nbt_util: w.data.output append value {}
data modify storage nbt_util: w.data.output[-1].key set from storage nbt_util: w.data.key
data modify storage nbt_util: w.data.output[-1].assignable_key set from storage nbt_util: w.data.assignable_key
data modify storage nbt_util: w.data.output[-1].value set from storage nbt_util: w.data.value

# 再帰
function nbt_util:compound/entries/loop