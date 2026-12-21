# week05 列挙型と switch

> **氏名：** （自分の名前）
> **最終更新：** 2026-12-21
> **AI利用レベル：** 演習は 2（生成コード可・4点セット必須）
> **リファレンス：** swift-grammar-code の `reference/05_enums.md`

# いちばん大事だと思ったこと

Swiftの列挙型`enum` は予め用意した選択肢の中から値を選ぶための型である。`switch`と組み合わせると値に応じて、特定の分岐処理を書ける。例:good pass failの3種類を用意し、条件に応じて表示

# なぜ大事だと思ったか（自分の言葉で）
決められた選択肢の中から、値を用意して管理できるので、データや状態を管理するのに分かりやすくまとめて、当てはまらない数値は`default`で処理を返せるのも大事な処理だと感じた。
# 短いコードの例

Gradeに　good pass failの3種類の選択肢を用意し、scoreが80だったら60..＜80は出力をされない　goodが表示される。　`default`と`break`の違いについて理解したい。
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
