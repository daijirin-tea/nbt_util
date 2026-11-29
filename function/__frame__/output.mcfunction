# `w.output`のみを`frames[-1]`に読み込む
data modify storage nbt_util: frames[-1].output set from storage nbt_util: w.output
data modify storage nbt_util: w set value {}