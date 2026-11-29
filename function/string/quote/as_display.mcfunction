# 1回エスケープ
data modify entity @s text set value {nbt:"w.data.input",storage:"nbt_util:",plain:1b}

# 値の保存
data modify storage nbt_util: w.data.quotation set from entity @s text.extra[0]
data modify storage nbt_util: w.data.escaped_string set from entity @s text.extra[1]

# 2回エスケープ
data modify entity @s text set value {nbt:"w.data.escaped_string",storage:"nbt_util:",plain:1b}

# 値の保存
data modify storage nbt_util: w.data.double_escaped_string set from entity @s text.extra[1]

# マクロ代入後(エスケープが1つ消える)に1回エスケープ状態になる
function nbt_util:string/quote/join with storage nbt_util: w.data

kill @s