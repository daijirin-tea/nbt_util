#> nbt_util:stringify/main
#
# NBTを文字列化して返します
#
# @input storage nbt_util: stack[-1].input: any
# @output storage nbt_util: stack[-1].output: string

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

# ほとんどはテキストディスプレイから実行する
# execute summon ... run ...はそのエンティティが読み込み範囲外でも可
execute positioned 0 -10000000 0 summon text_display run function nbt_util:stringify/as_display

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output