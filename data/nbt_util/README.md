# nbt_util

**API version:** `1.0.0`

**リリースタグ:** `mc26.3-v1.0.0-r1`

**対応 Minecraft:** Java Edition 26.3 - Java Edition 26.4.1

Minecraft のデータストレージ NBT を扱うデータパック用ライブラリです。NBT の型判定、リスト操作、コンパウンドのエントリー列挙、文字列処理、NBT の SNBT 文字列化を提供します。

## バージョンとリビジョン

リリースタグは `mc<Minecraft バージョン>-v<API バージョン>` の形式です。Minecraft バージョンは対応開始バージョンを表し、対応範囲は上記を参照してください。API を変更せずに README や配布設定などを修正した場合は、タグに `-r1`, `-r2` のようにリビジョンを付けて配布物を区別します。リビジョンなしのタグは初回配布です。

## 導入

データパックの `data/` 以下にある `nbt_util` 名前空間を、利用するデータパックへコピーしてください。Minecraft 26.3 用のパック形式を使用しています。ワールドに導入した後、`/reload` を実行すると `nbt_util:load` がスコアボードの目標を初期化します。

## API の呼び出し規約

各公開関数は `storage nbt_util:` の `frames[-1]` を入出力領域として使います。呼び出す前にフレーム配列を用意し、`input` を設定してください。呼び出し後の結果は `output` に入ります。

```mcfunction
data modify storage nbt_util: frames append value {}

# 「Hello, Minecraft!」に「Minecraft」が含まれるか調べる
data modify storage nbt_util: frames[-1].input set value {string:"Hello, Minecraft!",substring:"Minecraft"}

function nbt_util:string/contains

data get storage nbt_util: frames[-1].output
# 1b

data remove storage nbt_util: frames[-1]
```

ライブラリ内部でも再帰呼び出し用に `frames` を使います。。関数を連続して使う場合は、前回の `output` を読み取ってから次の `input` を設定します。関数は `storage nbt_util: w` と `storage nbt_util: temp` も作業領域として使います。

## 関数一覧

### NBT

| 関数 | 入力 (`frames[-1].input`) | 出力 (`frames[-1].output`) | 説明 |
| --- | --- | --- | --- |
| `nbt_util:type/of/main` | 任意のNBT値 | 型名の文字列 | NBT の型を `byte`, `short`, `int`, `long`, `float`, `double`, `string`, `byte_array`, `int_array`, `long_array`, `list`, `compound` のいずれかで返します。 |
| `nbt_util:compound/entries/main` | compound | `{key, assignable_key, value}` のリスト | 各キーと値を列挙します。`assignable_key` は `/data modify` のパスに使えるよう引用符を調整したキーです。 |
| `nbt_util:stringify/main` | 任意のNBT値 | SNBT 文字列 | NBT を文字列化して返します。 |

### リスト

| 関数 | 入力 (`frames[-1].input`) | 出力 (`frames[-1].output`) | 説明 |
| --- | --- | --- | --- |
| `nbt_util:list/contains/main` | `{list: リスト, value: 値}` | `0b` または `1b` | リストに値が含まれるか返します。 |
| `nbt_util:list/index_of/main` | `{list: リスト, value: 値}` | 整数 | 最初に一致する要素の 0 始まりインデックスを返します。見つからない場合は `-1` です。 |
| `nbt_util:list/reverse/main` | リスト | リスト | 要素の順序を反転します。 |
| `nbt_util:list/unique/main` | リスト | リスト | 重複要素を除いて返します。 |

### 文字列

| 関数 | 入力 (`frames[-1].input`) | 出力 (`frames[-1].output`) | 説明 |
| --- | --- | --- | --- |
| `nbt_util:string/contains/main` | `{string: 文字列, substring: 部分文字列}` | `0b` または `1b` | 部分文字列が含まれるか返します。 |
| `nbt_util:string/starts_with/main` | `{string: 文字列, prefix: 接頭辞}` | `0b` または `1b` | 接頭辞で始まるか返します。 |
| `nbt_util:string/ends_with/main` | `{string: 文字列, suffix: 接尾辞}` | `0b` または `1b` | 接尾辞で終わるか返します。 |
| `nbt_util:string/split/main` | `{string: 文字列, separator: 区切り文字列}` | 文字列のリスト | 区切り文字列で分割します。 |
| `nbt_util:string/join/main` | 文字列のリスト | 文字列 | リストの文字列を連結します。 |
| `nbt_util:string/quote/main` | 文字列 | クォート済み文字列 | SNBT 内で利用できるよう文字列を引用符で囲みます。 |

## ライセンス

[MIT License](./LICENSE)
