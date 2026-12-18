# week04 構造体とクラス、値型と参照型

> **氏名：** 竹岡修一
> **最終更新：** 2026-12-14
> **AI利用レベル：** 演習は 2（生成コード可・4点セット必須）
> **リファレンス：** swift-grammar-code の `reference/04_structs_classes.md`

# いちばん大事だと思ったこと

Swiftの構造体`struct` と`class`は複数のデータを1つにまとめて管理する仕組みだということ　`struct` は値型で`class`は参照型という違いがある。

# なぜ大事だと思ったか（自分の言葉で）

構造体とクラスを使うことで、名前や点数、商品名や価格など、関連するデータをまとめて管理できることが分かった。

また、同じデータをコピーして個別に変更したい場合は`struct` 、複数の場所から同じデータを共有して変更したい場合は`class`が適しているといった使い分けが必要だと感じた。


# 短いコードの例

タプル？の中身を変えたらエラーになる
```Swift
struct Student {
    var name: String
    var score: Int
}

let taro = Student(name: "電子太郎", score: 82)

print("\(taro.name)は\(taro.score)点です。")
```
