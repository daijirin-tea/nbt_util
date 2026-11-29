# キーのパスを文字列として結合
function nbt_util:__frame__/store
data modify storage nbt_util: temp set from storage nbt_util: w
data modify storage nbt_util: w set value {input:[]}
data modify storage nbt_util: w.input append value "w.data.nbt."
data modify storage nbt_util: w.input append from storage nbt_util: temp.data.key_first
data modify storage nbt_util: w.input append from storage nbt_util: temp.data.key_second
data modify storage nbt_util: w.input append from storage nbt_util: temp.data.key_third
data modify storage nbt_util: frames append from storage nbt_util: w
function nbt_util:string/join/main
data modify storage nbt_util: temp set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
function nbt_util:__frame__/load

# 出力結果の代入、temp削除
data modify storage nbt_util: w.data.key_path set from storage nbt_util: temp.output
data modify storage nbt_util: temp set value {}

# クオートする
data modify entity @s text set value {nbt:"w.data.key_path",storage:"nbt_util:",plain:1b}
# -> {extra:["\"","w.data.nbt. ...","\""],text:""}
data modify storage nbt_util: w.data.quoted_key_path_first set from entity @s text.extra[0]
data modify storage nbt_util: w.data.quoted_key_path_second set from entity @s text.extra[1]
data modify storage nbt_util: w.data.quoted_key_path_third set from entity @s text.extra[2]

# 子要素をstringify
function nbt_util:stringify/remove_pretty_print/compound/expand with storage nbt_util: w.data