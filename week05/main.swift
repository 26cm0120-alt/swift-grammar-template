// week05 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week05/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。
// week05: 列挙型と switch
// このプログラムは、決まった選択肢から1つを選ぶ型（列挙型）と、それを switch で分ける書き方を練習します。
//
// 使い方
//   1. week05 のプロジェクト Swift_week05 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます
enum Grade{
    case good
    case pass
    case fail
}

let grade = Grade.pass
print(grade)

switch grade {
case.good:print("よくできました")
case.pass:print("合格です")
case.fail:print("再テストです")
}

enum Signal {
    case red
    case yellow
    case green
}
let signal = Signal.red
print(signal)
switch signal {
case.red:print("止まれ")
case.yellow:print("注意")
case.green:print("進め")
}

enum Weather {
    case sunny
    case cloudy
    case rainy
}
let today = Weather.rainy
print(today)
switch today {
case.sunny:print("晴れ")
case.cloudy:print("曇り")
case.rainy:print("雨")
}
