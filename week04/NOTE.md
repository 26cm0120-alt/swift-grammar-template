# week04 構造体とクラス、値型と参照型

> **氏名：** （自分の名前）
> **最終更新：** YYYY-MM-DD
> **AI利用レベル：** 演習は 2（生成コード可・4点セット必須）
> **リファレンス：** swift-grammar-code の `reference/04_structs_classes.md`

# いちばん大事だと思ったこと

`if let` と`guard let`の使い分けは値があるかないかで処理条件を変えたい時に変えることと、関数はfuncで書き始め、関数名、引数、引数の型を指定する

# なぜ大事だと思ったか（自分の言葉で）

この書き方を使い分けられることによって、書き方の長さや読みやすさが変わると思った。また、名簿から合計を求めるだけなら〜や点数で合否を出す際に点数がないと〜など作成したい処理内容も理解していなきゃ書けないと思った。

# 短いコードの例

点数が存在しなければ、合格判定そのものができないとのこと
```Swift
func judge(name: String, in table: [String: Int]) -> String {

    guard let score = table[name] else {
        return "名簿にありません"
    }

    if score >= 60 {
        return "合格"
    } else {
        return "再テスト"
    }
}
```
