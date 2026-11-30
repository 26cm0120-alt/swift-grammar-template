// week03 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week03/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。
// week03: 関数
// このプログラムは、名簿（名前から点数を引く辞書）を使って、
// 点数を表示する関数や、合格かどうかを判定する関数を作ります。
//
// 使い方
//   1. week03 のプロジェクト Swift_week03 の main.swift を開く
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

// MARK: - 名簿（week01・week02 と同じ5人です）

let scoreOf: [String: Int] = [
    "電子太郎": 82,
    "電子花子": 55,
    "山田一郎": 91,
    "佐藤みなみ": 60,
    "グエン・アン": 72,
]

// MARK: - ここから下に、授業で打つコードを足していきます
func printTitle(){
    print("=== 成績 ===")
}
printTitle()
printTitle()

func printScore(name : String, score: Int){
    
    print("\(name)は\(score)点です。")
}
printScore(name:"電子太郎",score: 82)
printScore(name:"電子花子",score: 55)

func isPassend(score: Int) -> Bool{
    return score >= 60
}
print(isPassend(score:82))

func judge(score: Int) -> String{
    if score >= 80{
        return "合格"
    }
    return "再テスト"
}
print(judge(score: 82))   // 合格
print(judge(score: 55))   // 再テスト

print(judge(score: scoreOf["電子太郎"] ?? 0))   // 合格
print(judge(score: scoreOf["鈴木"] ?? 0))       // 再テスト

func isPerfect(score: Int) -> Bool{
    return score == 100
}
print(isPerfect(score: 100))   // true

func rank(score: Int) -> String{
    if score >= 80 {
        return "A"
    }
    return "B"
}
print(rank(score: 91)) //A

func group(score: Int) -> String{
    if score >= 70 {
        return "上位"
    }
    return "下位"
}
print(group(score:72)) //上位
print(group(score:55)) //下位
