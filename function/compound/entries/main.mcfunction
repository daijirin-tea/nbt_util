#> nbt_util:compound/entries/main
#
# コンパウンドのプロパティのリストを取得します
#
# @input storage nbt_util: frames[-1].input: compound
# @output storage nbt_util: frames[-1].output: {key:string,assignable_key,value:any}[] - `{'"':1}`の場合、`{key:'"',assignable_key:"'\"'",value:1}`のようになる

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

# 初期化
data modify storage nbt_util: w.data.output set value []

# テキストディスプレイから実行する
# execute summon ... run ...はそのエンティティが読み込み範囲外でも可
execute if data storage nbt_util: w.data.input{} positioned 0 -10000000 0 summon text_display run function nbt_util:compound/entries/as_display

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output