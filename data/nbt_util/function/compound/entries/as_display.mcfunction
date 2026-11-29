data modify entity @s text set value {nbt:"w.data.input",storage:"nbt_util:",plain:1b}

# 値の保存
data modify storage nbt_util: w.data.text set from entity @s text.extra

#`{`と`}`の削除
data remove storage nbt_util: w.data.text[0]
data remove storage nbt_util: w.data.text[-1]

# 各プロパティ
function nbt_util:compound/entries/loop

kill @s