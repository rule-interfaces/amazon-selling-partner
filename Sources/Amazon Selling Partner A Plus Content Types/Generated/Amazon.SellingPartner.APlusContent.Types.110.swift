public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionAnswerPair: Hashable, Sendable, JSON.Coded {
        public var question: Amazon.SellingPartner.APlusContent.TextComponent
        public var answer: Amazon.SellingPartner.APlusContent.ParagraphComponent

        public init(question: Amazon.SellingPartner.APlusContent.TextComponent, answer: Amazon.SellingPartner.APlusContent.ParagraphComponent) {
            self.question = question
            self.answer = answer
        }
    }
}
