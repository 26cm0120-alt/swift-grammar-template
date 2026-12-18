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
//12/21
struct Student {
    var name: String
    var score: Int
}
let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は \(taro.score) 点です")   // 電子太郎は 82 点です

func judgeGrade(score: Int) -> Grade {
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
    default: return .fail
    }
}
print(judgeGrade(score: 72))   // pass

let score = 72.0
print(score)
switch score {
case 80...100: print("よくできました")
case 60...79: print("合格です")
default:print("再テストです")
}

let age = 8
print(age)
switch age {
case 0...5: print("無料")
case 6...12: print("子供料金")
default: print("大人料金")
}

let battery = 50
print(battery)
switch battery {
case 50...100: print("充電は十分です")
case 20...50: print("充電は少なめです")
default: print("充電してください")
}

func judgeGrade2(score: Int) -> Grade {
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
    default: return.fail
    }
}
print(judgeGrade(score: 72))   // pass

let result = judgeGrade(score: 91)
print(result)
switch result {
case .good: print("よくできました")
case .pass: print("合格です")
case .fail: print("再テストです")
}
enum Ticket {
    case free
    case child
    case adult
}
func judgeTicket(age: Int) -> Ticket {
    switch age {
    case 0...5: return .free
    case 6...12: return.child
    default: return .adult
    }
}
print(judgeTicket(age: 30))   // adult

enum Power {
    case high
    case middle
    case low
}
func judgePower(battery: Int) -> Power {
    switch battery {
    case 50...100: return .high
    case 20...49: return .middle
    default: return .low
    }
}
print (judgePower(battery: 100))   // low

let point = 95
print(point)
switch point {
case 60...100: print("合格です")
case 80...100: print("よくできました")
default: print("再テストです")
}


print(judgeGrade(score: 79))
print(judgeGrade(score: 59))
print(judgeGrade2(score: 80))
