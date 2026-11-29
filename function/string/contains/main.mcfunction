#> nbt_util:string/contains/main
#
# 指定した文字列が含まれるかを判断します
#
# @input storage nbt_util: frames[-1].input: {string:string,substring:string}
# @output storage nbt_util: frames[-1].output: 0b | 1b

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input

# 初期値
scoreboard players set $nbt_util nbt_util.start_index 0
scoreboard players set $nbt_util nbt_util.end_index 0
execute store result score $nbt_util nbt_util.main_length run data get storage nbt_util: w.data.input.string
execute store result score $nbt_util nbt_util.sub_length run data get storage nbt_util: w.data.input.substring
data modify storage nbt_util: w.data.output set value 0b

# ループ
function nbt_util:string/contains/loop

data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output