#> nbt_util:string/split/main
#
# 指定した文字列で分割します
#
# @input storage nbt_util: frames[-1].input: {string:string,separator:string}
# @output storage nbt_util: frames[-1].output: string[]

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

# 初期値
scoreboard players set $nbt_util nbt_util.start_index 0
scoreboard players set $nbt_util nbt_util.end_index 0
execute store result score $nbt_util nbt_util.main_length run data get storage nbt_util: w.data.input.string
execute store result score $nbt_util nbt_util.sub_length run data get storage nbt_util: w.data.input.separator
data modify storage nbt_util: w.data.output set value []

# ループ
function nbt_util:string/split/loop

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output