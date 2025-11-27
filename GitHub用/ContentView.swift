import SwiftUI

// クイズの質問を表すデータ構造
struct Question {
    let text: String
    let choices: [String]
    let correctAnswer: Int
}

struct ContentView: View {
    let questions = [
        Question(text: "イランの首都はどこ？",
                choices: ["バグダード", "テヘラン", "イスファハーン", "イスタンブール"],
                correctAnswer: 1),
        Question(text: "フランスと最も長く国境線を接している国はどこ",
                choices: ["ドイツ", "ブラジル", "アルゼンチン", "スペイン"],
                correctAnswer: 1),
        Question(text: "地球は太陽系の何番目に大きい惑星？",
                choices: ["4番目", "5番目", "6番目", "7番目"],
                correctAnswer: 1),
        Question(text: "中国で最も高い山は？",
                choices: ["エベレスト", "K2", "泰山", "五台山"],
                correctAnswer: 0),
        Question(text: "アメリカ合衆国の50州のうち、経度の点で最も東にある州はどこでしょう、？",
                choices: ["カルフォルニア州", "フロリダ州", "アラスカ州", "ハワイ州"],
                correctAnswer: 2)
    ]
    
    @State private var currentQuestionIndex = 0
    @State private var score = 0
    @State private var selectedAnswer: Int? = nil
    @State private var showResult = false
    @State private var isQuizFinished = false
    
    var body: some View {
        VStack(spacing: 20) {
            if !isQuizFinished {
                Text("問題 \(currentQuestionIndex + 1) / \(questions.count)")
                    .font(.headline)
                    .padding()
                
                //質問
                Text(questions[currentQuestionIndex].text)
                    .font(.title2)
                    .padding()
                    .multilineTextAlignment(.center)
                
                // 選択肢ボタン
                ForEach(0..<questions[currentQuestionIndex].choices.count, id: \.self) { index in
                    Button(action: {
                        selectedAnswer = index
                        checkAnswer()
                    }) {
                        Text(questions[currentQuestionIndex].choices[index])
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(buttonColor(for: index))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .disabled(showResult)
                }
                .padding(.horizontal)
                
                // 結果表示
                if showResult {
                    if selectedAnswer == questions[currentQuestionIndex].correctAnswer {
                        Text("✅")
                            .font(.title)
                            .foregroundColor(.green)
                    } else {
                        Text("❌")
                            .font(.title)
                            .foregroundColor(.red)
                    }
                    
                    Button("次へ") {
                        nextQuestion()
                    }
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                
            } else {
                // 最終結果画面
                VStack(spacing: 20) {
                    Text("クイズ終了")
                        .font(.largeTitle)
                        .bold()
                    
                    Text("あなたのスコア")
                        .font(.title2)
                    
                    Text("\(score) / \(questions.count)")
                        .font(.system(size: 60))
                        .bold()
                        .foregroundColor(.blue)
                    
                    Text(resultMessage())
                        .font(.title3)
                        .padding()
                    
                    Button("もう一度") {
                        resetQuiz()
                    }
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
            }
        }
        .padding()
    }
    
    // 答えをチェックする
    func checkAnswer() {
        showResult = true
        if selectedAnswer == questions[currentQuestionIndex].correctAnswer {
            score += 1
        }
    }
    
    // 次の質問へ進む
    func nextQuestion() {
        if currentQuestionIndex < questions.count - 1 {
            currentQuestionIndex += 1
            selectedAnswer = nil
            showResult = false
        } else {
            isQuizFinished = true
        }
    }
    
    // ボタンの色を決定
    func buttonColor(for index: Int) -> Color {
        if showResult {
            if index == questions[currentQuestionIndex].correctAnswer {
                return Color.green
            } else if index == selectedAnswer {
                return Color.red
            }
        }
        return Color.blue
    }
    
    // 結果メッセージ
    func resultMessage() -> String {
        let percentage = Double(score) / Double(questions.count) * 100
        if percentage == 100 {
            return "完璧"
        } else if percentage >= 80 {
            return "素晴らしい"
        } else if percentage >= 60 {
            return "普通"
        } else {
            return "笑"
        }
    }
    
    // クイズをリセット
    func resetQuiz() {
        currentQuestionIndex = 0
        score = 0
        selectedAnswer = nil
        showResult = false
        isQuizFinished = false
    }
}

#Preview {
    ContentView()
}
