import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryQuestionsModule: Hashable, Sendable, JSON.Coded {
        @Named("questionAnswerPairs")
        public var questionAnswerPairs: [Amazon.`Selling Partner`.APlusContent.QuestionAnswerPairs]

        public init(questionAnswerPairs: [Amazon.`Selling Partner`.APlusContent.QuestionAnswerPairs]) {
            self.questionAnswerPairs = questionAnswerPairs
        }
    }
}
