public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionAnswerPair: Hashable, Sendable, JSON.Coded {
        public var question: Amazon.`Selling Partner`.APlusContent.TextComponent
        public var answer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent

        public init(question: Amazon.`Selling Partner`.APlusContent.TextComponent, answer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent) {
            self.question = question
            self.answer = answer
        }
    }
}
