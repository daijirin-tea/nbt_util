#> nbt_util:string/join/join_2/main
#
# 内部、text_displayとして
# 2つの文字列を結合します
#
# @input storage nbt_util: frames[-1].input: {left:string,right:string}
# @output storage nbt_util: frames[-1].output: string

# テキストコンポーネントのエスケープを用いる
# もとの文字列の中で一番最初に使われるクオーテーションが`"`の場合、`'`でクオートされる(クオートに使われていない方はエスケープされない)
# そのため、`left`の先頭と`right`の先頭に`'`を付けることでクオーテーションを`"`にする

function nbt_util:__frame__/input
data modify storage nbt_util: w.data.input set from storage nbt_util: w.input
data modify storage nbt_util: w.data.entity_text set from entity @s text

# `left`をエスケープ
data modify entity @s text set value {nbt:"w.data.input.left",storage:"nbt_util:",plain:1b}
# -> {extra:[string, string, string],text:""}

# `left`の前に`'"`を付ける(この際マクロを使用するので先ほどのエスケープが消える)
data modify storage nbt_util: w.data.quotation set from entity @s text.extra[0]
data modify storage nbt_util: w.data.escaped_left set from entity @s text.extra[1]
function nbt_util:string/join/join_2/arrange_left with storage nbt_util: w.data

# `right`をエスケープ
data modify entity @s text set value {nbt:"w.data.input.right",storage:"nbt_util:",plain:1b}

# `right`の前に`'"`を付ける(この際マクロを使用するので先ほどのエスケープが消える)
data modify storage nbt_util: w.data.quotation set from entity @s text.extra[0]
data modify storage nbt_util: w.data.escaped_right set from entity @s text.extra[1]
function nbt_util:string/join/join_2/arrange_right with storage nbt_util: w.data

# もう一度`left`をエスケープ(この際クオーテーションが`"`としてエスケープされる)
data modify entity @s text set value {nbt:"w.data.arranged_left",storage:"nbt_util:",plain:1b}
data modify storage nbt_util: w.data.escaped_arranged_left set from entity @s text.extra[1]

# `right`をエスケープ(この際クオーテーションが`"`としてエスケープされる)
data modify entity @s text set value {nbt:"w.data.arranged_right",storage:"nbt_util:",plain:1b}
data modify storage nbt_util: w.data.escaped_arranged_right set from entity @s text.extra[1]

# 前後の余計な`'"`を消す
data modify storage nbt_util: w.data.escaped_arranged_left set string storage nbt_util: w.data.escaped_arranged_left 1
data modify storage nbt_util: w.data.escaped_arranged_right set string storage nbt_util: w.data.escaped_arranged_right 1

# マクロで結合
function nbt_util:string/join/join_2/join_arranged with storage nbt_util: w.data

data modify entity @s text set from storage nbt_util: w.data.entity_text
data modify storage nbt_util: w.output set from storage nbt_util: w.data.output
function nbt_util:__frame__/output