# compound
execute if data storage nbt_util: w.data.input{} run return run data modify storage nbt_util: w.data.output set value "compound"

# list, byte_array, int_array, long_array
data modify storage nbt_util: w.data.copy set from storage nbt_util: w.data.input
data remove storage nbt_util: w.data.copy[]
execute if data storage nbt_util: w.data{copy:[]} run return run data modify storage nbt_util: w.data.output set value "list"
execute if data storage nbt_util: w.data{copy:[B;]} run return run data modify storage nbt_util: w.data.output set value "byte_array"
execute if data storage nbt_util: w.data{copy:[I;]} run return run data modify storage nbt_util: w.data.output set value "int_array"
execute if data storage nbt_util: w.data{copy:[L;]} run return run data modify storage nbt_util: w.data.output set value "long_array"

# string
data modify storage nbt_util: w.data.string set string storage nbt_util: w.data.input
execute store success score $nbt_util nbt_util.success run data modify storage nbt_util: w.data.string set from storage nbt_util: w.data.input
execute if score $nbt_util nbt_util.success matches 0 run return run data modify storage nbt_util: w.data.output set value "string"

# byte, short, long, float, double
data modify storage nbt_util: w.data.suffix set string storage nbt_util: w.data.input -1
execute if data storage nbt_util: w.data{suffix:"b"} run return run data modify storage nbt_util: w.data.output set value "byte"
execute if data storage nbt_util: w.data{suffix:"s"} run return run data modify storage nbt_util: w.data.output set value "short"
execute if data storage nbt_util: w.data{suffix:"L"} run return run data modify storage nbt_util: w.data.output set value "long"
execute if data storage nbt_util: w.data{suffix:"f"} run return run data modify storage nbt_util: w.data.output set value "float"
execute if data storage nbt_util: w.data{suffix:"d"} run return run data modify storage nbt_util: w.data.output set value "double"

# int
return run data modify storage nbt_util: w.data.output set value "int"