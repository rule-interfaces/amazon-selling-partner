public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Faq: Hashable, Sendable, JSON.Coded {
        public var question: Amazon.SellingPartner.APlusContent.ParagraphComponent
        public var answer: Amazon.SellingPartner.APlusContent.ParagraphComponent

        public init(question: Amazon.SellingPartner.APlusContent.ParagraphComponent, answer: Amazon.SellingPartner.APlusContent.ParagraphComponent) {
            self.question = question
            self.answer = answer
        }
    }
}
