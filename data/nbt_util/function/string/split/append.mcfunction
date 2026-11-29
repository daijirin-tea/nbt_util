execute store result storage nbt_util: w.data.start_index int 1 run scoreboard players get $nbt_util nbt_util.start_index
execute store result storage nbt_util: w.data.end_index int 1 run scoreboard players get $nbt_util nbt_util.end_index

function nbt_util:string/split/append/macro with storage nbt_util: w.data