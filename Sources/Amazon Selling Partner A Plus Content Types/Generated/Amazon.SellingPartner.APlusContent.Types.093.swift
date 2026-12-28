import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionAnswerPairs: Hashable, Sendable, JSON.Coded {
        @Named("questionAnswerPair")
        public var questionAnswerPair: Amazon.SellingPartner.APlusContent.QuestionAnswerPair

        public init(questionAnswerPair: Amazon.SellingPartner.APlusContent.QuestionAnswerPair) {
            self.questionAnswerPair = questionAnswerPair
        }
    }
}
