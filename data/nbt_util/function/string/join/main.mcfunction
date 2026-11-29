#> nbt_util:string/join/main
#
# 文字列の結合をします
#
# @input storage nbt_util: frames[-1].input: string[]
# @output storage nbt_util: frames[-1].output: string

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

# list_b[0] = list_a[0] + list_b[1]
# list_b[1] = list_a[2] + list_b[3]
# のようにやり、すべて処理したら`list_a`に`list_b`を代入、繰り返す

# 初期化
data modify storage nbt_util: w.data.output set value ""
data modify storage nbt_util: w.data.list_a set from storage nbt_util: w.data.input
data modify storage nbt_util: w.data.list_b set value []

# ほとんどはテキストディスプレイから実行する
# execute summon ... run ...はそのエンティティが読み込み範囲外でも可
execute positioned 0 -10000000 0 summon text_display run function nbt_util:string/join/as_display

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output