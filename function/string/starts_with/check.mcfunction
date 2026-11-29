execute store result score $nbt_util nbt_util.main_length run data get storage nbt_util: w.data.input.string
execute store result score $nbt_util nbt_util.sub_length run data get storage nbt_util: w.data.input.prefix

# prefixがstringより長ければ0b
execute if score $nbt_util nbt_util.sub_length > $nbt_util nbt_util.main_length run return run data modify storage nbt_util: w.data.output set value 0b

# 長さ分切り取る
execute store result storage nbt_util: w.data.sub_length int 1 run scoreboard players get $nbt_util nbt_util.sub_length
function nbt_util:string/starts_with/extract with storage nbt_util: w.data

# 一致判断
execute store success score $nbt_util nbt_util.success run data modify storage nbt_util: w.data.extracted_string set from storage nbt_util: w.data.input.prefix
execute if score $nbt_util nbt_util.success matches 0 run return run data modify storage nbt_util: w.data.output set value 1b
data modify storage nbt_util: w.data.output set value 0b