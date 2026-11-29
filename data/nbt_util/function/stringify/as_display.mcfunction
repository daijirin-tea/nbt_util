# textにnbtをplainで代入すると、NBTをテキストコンポーネントとしてあらわした`{text:"",extra:string[]}`となる
data modify entity @s text set value {nbt:"w.data.input",storage:"nbt_util:",plain:1b}

# プリティプリントの余計なスペース、`<...>`での省略を削除
function nbt_util:__frame__/store
data modify storage nbt_util: temp set from storage nbt_util: w
data modify storage nbt_util: w set value {input:{}}
data modify storage nbt_util: w.input.nbt set from storage nbt_util: temp.data.input
data modify storage nbt_util: w.input.text set from entity @s text.extra
data modify storage nbt_util: frames append from storage nbt_util: w
function nbt_util:stringify/remove_pretty_print/main
data modify storage nbt_util: temp set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
function nbt_util:__frame__/load

# 出力結果の代入、temp削除
data modify storage nbt_util: w.data.output set from storage nbt_util: temp.output.result
data modify storage nbt_util: temp set value {}

kill @s