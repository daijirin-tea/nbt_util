# 配列を条件で絞ると部分一致となる
$execute if data storage nbt_util: w.data{used_list:[$(element)]} run return 1

data modify storage nbt_util: w.data.output append from storage nbt_util: w.data.element
data modify storage nbt_util: w.data.used_list append from storage nbt_util: w.data.element