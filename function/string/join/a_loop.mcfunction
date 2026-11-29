# `list_a`が1つだけならばそれをそのまま`list_b`に追加、`list_a`から削除
execute if data storage nbt_util: w.data.list_a[0] unless data storage nbt_util: w.data.list_a[1] run \
    data modify storage nbt_util: w.data.list_b append from storage nbt_util: w.data.list_a[0]
execute if data storage nbt_util: w.data.list_a[0] unless data storage nbt_util: w.data.list_a[1] run \
    data remove storage nbt_util: w.data.list_a[0]

# `list_a`が空になり、`list_b`が空 -> return(デフォルトの`""`が返される)
# `list_a`が空になり、`list_b`が空でない -> `list_a`に`list_b`を代入して繰り返す
execute unless data storage nbt_util: w.data.list_a[0] run return run \
    execute if data storage nbt_util: w.data.list_b[0] run function nbt_util:string/join/b_to_a

# 2つずつ結合
function nbt_util:__frame__/store
data modify storage nbt_util: temp set from storage nbt_util: w
data modify storage nbt_util: w set value {input:{}}
data modify storage nbt_util: w.input.left set from storage nbt_util: temp.data.list_a[0]
data modify storage nbt_util: w.input.right set from storage nbt_util: temp.data.list_a[1]
data modify storage nbt_util: frames append from storage nbt_util: w
function nbt_util:string/join/join_2/main
data modify storage nbt_util: temp set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
function nbt_util:__frame__/load

# 出力結果の代入、temp削除
data modify storage nbt_util: w.data.list_b append from storage nbt_util: temp.output
data modify storage nbt_util: temp set value {}

# `list_a`の2要素を削除
data remove storage nbt_util: w.data.list_a[0]
data remove storage nbt_util: w.data.list_a[0]

# 再帰
function nbt_util:string/join/a_loop