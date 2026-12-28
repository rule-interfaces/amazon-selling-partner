import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryQuestionsModule: Hashable, Sendable, JSON.Coded {
        @Named("questionAnswerPairs")
        public var questionAnswerPairs: [Amazon.SellingPartner.APlusContent.QuestionAnswerPairs]

        public init(questionAnswerPairs: [Amazon.SellingPartner.APlusContent.QuestionAnswerPairs]) {
            self.questionAnswerPairs = questionAnswerPairs
        }
    }
}
