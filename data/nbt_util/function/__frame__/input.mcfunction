# `frames[-1].input`のみを`w`に読み込む
data modify storage nbt_util: w set value {}
data modify storage nbt_util: w.input set from storage nbt_util: frames[-1].input