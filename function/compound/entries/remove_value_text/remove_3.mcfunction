data remove storage nbt_util: w.data.text[0]
data remove storage nbt_util: w.data.text[0]
data remove storage nbt_util: w.data.text[0]

execute unless score $nbt_util nbt_util.depth matches 0 run function nbt_util:compound/entries/remove_value_text