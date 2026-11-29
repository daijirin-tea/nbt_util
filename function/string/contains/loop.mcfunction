# end_indexを現在のインデックスとする

# 文字列の範囲外になったらreturn
execute if score $nbt_util nbt_util.end_index >= $nbt_util nbt_util.main_length run return 1

# インクリメント
scoreboard players add $nbt_util nbt_util.end_index 1

# ターゲットの文字をチェックするためのインデックス
# 一文字目だったらスコア`nbt_util.end_index`は1だが、
# この文字自体をセパレータの文字出ないかを考慮するため、-1する
execute store result storage nbt_util: w.data.start_index int 1 run scoreboard players get $nbt_util nbt_util.end_index
execute store result storage nbt_util: w.data.sub_length int 1 run scoreboard players get $nbt_util nbt_util.sub_length
data modify storage nbt_util: w.data.start_index set compute default integer {\
    type: "sub",\
    left: {type:"storage", path:"w.data.start_index", storage:"nbt_util:"},\
    right: 1\
}
data modify storage nbt_util: w.data.end_index set compute default integer {\
    type: "add",\
    inputs: [\
        {type:"storage", path:"w.data.start_index", storage:"nbt_util:"},\
        {type:"storage", path:"w.data.sub_length", storage:"nbt_util:"},\
    ]\
}

# 長さ分を取得
# 文字列の範囲外を指定すると失敗するので、初期値をありえない値に
data modify storage nbt_util: w.data.sliced_string set value {}
function nbt_util:string/contains/get_sliced_string with storage nbt_util: w.data

# ターゲットの文字でなければcontinue
execute store success score $nbt_util nbt_util.success run data modify storage nbt_util: w.data.sliced_string set from storage nbt_util: w.data.input.substring
execute if score $nbt_util nbt_util.success matches 1 run return run function nbt_util:string/contains/loop

# ターゲットの文字が含まれていたら終了
data modify storage nbt_util: w.data.output set value 1b