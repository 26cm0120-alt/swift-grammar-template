# week05 列挙型と switch

> **氏名：** （自分の名前）
> **最終更新：** 2026-12-21
> **AI利用レベル：** 演習は 2（生成コード可・4点セット必須）
> **リファレンス：** swift-grammar-code の `reference/05_enums.md`

# いちばん大事だと思ったこと

Swiftの列挙型`enum` は予め

# なぜ大事だと思ったか（自分の言葉で）

構造体とクラスを使うことで、名前や点数、商品名や価格など、関連するデータをまとめて管理できることが分かった。

また、同じデータをコピーして個別に変更したい場合は`struct` 、複数の場所から同じデータを共有して変更したい場合は`class`が適しているといった使い分けが必要だと感じた。


# 短いコードの例

タプル？の中身を変えたらエラーになる
```Swift
enum Grade {
    case good
    case pass
    case fail
}

func judgeGrade(score: Int) -> Grade {
    switch score {
    case 80...100:
        return .good
    case 60..<80:
        return .pass
    default:
        return .fail
    }
}

print(judgeGrade(score: 72))


```
