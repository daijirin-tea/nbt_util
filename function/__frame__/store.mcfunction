# すべてのデータを`frames[-1]`に書き込む
execute store result storage nbt_util: w.scores[{objective:"nbt_util.success"}].score int 1 run scoreboard players get $nbt_util nbt_util.success
execute store result storage nbt_util: w.scores[{objective:"nbt_util.depth"}].score int 1 run scoreboard players get $nbt_util nbt_util.depth
execute store result storage nbt_util: w.scores[{objective:"nbt_util.main_length"}].score int 1 run scoreboard players get $nbt_util nbt_util.main_length
execute store result storage nbt_util: w.scores[{objective:"nbt_util.sub_length"}].score int 1 run scoreboard players get $nbt_util nbt_util.sub_length
execute store result storage nbt_util: w.scores[{objective:"nbt_util.index"}].score int 1 run scoreboard players get $nbt_util nbt_util.index
execute store result storage nbt_util: w.scores[{objective:"nbt_util.start_index"}].score int 1 run scoreboard players get $nbt_util nbt_util.start_index
execute store result storage nbt_util: w.scores[{objective:"nbt_util.end_index"}].score int 1 run scoreboard players get $nbt_util nbt_util.end_index
execute store result storage nbt_util: w.scores[{objective:"nbt_util.count"}].score int 1 run scoreboard players get $nbt_util nbt_util.count

data modify storage nbt_util: frames[-1] set from storage nbt_util: w