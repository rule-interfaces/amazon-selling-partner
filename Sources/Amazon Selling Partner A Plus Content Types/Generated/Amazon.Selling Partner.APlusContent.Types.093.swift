import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionAnswerPairs: Hashable, Sendable, JSON.Coded {
        @Named("questionAnswerPair")
        public var questionAnswerPair: Amazon.`Selling Partner`.APlusContent.QuestionAnswerPair

        public init(questionAnswerPair: Amazon.`Selling Partner`.APlusContent.QuestionAnswerPair) {
            self.questionAnswerPair = questionAnswerPair
        }
    }
}
