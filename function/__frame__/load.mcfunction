# すべてのデータを`frames[-1]`から読み込む
data modify storage nbt_util: w set from storage nbt_util: frames[-1]

execute store result score $nbt_util nbt_util.success run data get storage nbt_util: w.scores[{objective:"nbt_util.success"}].score
execute store result score $nbt_util nbt_util.depth run data get storage nbt_util: w.scores[{objective:"nbt_util.depth"}].score
execute store result score $nbt_util nbt_util.main_length run data get storage nbt_util: w.scores[{objective:"nbt_util.main_length"}].score
execute store result score $nbt_util nbt_util.sub_length run data get storage nbt_util: w.scores[{objective:"nbt_util.sub_length"}].score
execute store result score $nbt_util nbt_util.index run data get storage nbt_util: w.scores[{objective:"nbt_util.index"}].score
execute store result score $nbt_util nbt_util.start_index run data get storage nbt_util: w.scores[{objective:"nbt_util.start_index"}].score
execute store result score $nbt_util nbt_util.end_index run data get storage nbt_util: w.scores[{objective:"nbt_util.end_index"}].score
execute store result score $nbt_util nbt_util.count run data get storage nbt_util: w.scores[{objective:"nbt_util.count"}].score