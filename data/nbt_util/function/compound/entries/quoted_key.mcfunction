data modify storage nbt_util: w.data.key_first set from storage nbt_util: w.data.text[0].text
data modify storage nbt_util: w.data.key_second set from storage nbt_util: w.data.text[0].extra[0]
data modify storage nbt_util: w.data.key_third set from storage nbt_util: w.data.text[0].extra[1]

# クオートなしのキーを代入
function nbt_util:compound/entries/quoted_key/set_key with storage nbt_util: w.data

data modify entity @s text set value {nbt:"w.data.key_second",storage:"nbt_util:",plain:1b}
data modify storage nbt_util: w.data.key_second set from entity @s text.extra[1]

# クオートありのキーを代入
function nbt_util:compound/entries/quoted_key/set_assignable_key with storage nbt_util: w.data