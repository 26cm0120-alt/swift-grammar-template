// week06 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week06/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。
// week06: クロージャと高階関数
// このプログラムは、「どう処理するか」を { } で渡す書き方（クロージャ）を使って、点数の一覧から必要なものを取り出したり、作りかえたりする練習をします。
//
// 使い方
//   1. week06 のプロジェクト Swift_week06 の main.swift を開く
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

//let scores = [90,55,75]
//let passed = scores.filter { $0 >= 60 }
//print(passed)

let scores = [90, 55, 75]
var passed: [Int] = []
for score in scores {
    if score >= 60 {
        passed.append(score)
    }
}
print(passed)

let passed2 = scores.filter { score in score >= 60}
print(passed2)

let passed3 = scores.filter { $0 >= 60 }
print(passed3)


let added = scores.map { score in score + 5 }
print(added)
let labels = scores.map { "\($0)点"}
print(labels)

let ages = [8,20,15,10]
let adults = ages.filter { age in age >= 18}
print(adults)

let prices = [100,250,80]
let cheap = prices.filter {$0 < 100}
print(cheap)

let doubled = prices.map {price in price * 2}
print(doubled)

let numbers = [3, 8, 5, 10]
print(numbers.filter { $0 > 5 })
print(numbers.map { $0 * 10 })
print(numbers)

print(numbers.map { $0 > 5 })
