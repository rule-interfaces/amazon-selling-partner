import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChildAsinMentionMetrics: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("numberOfMentions")
        public var numberOfMentions: Int64

        public init(asin: String, numberOfMentions: Int64) {
            self.asin = asin
            self.numberOfMentions = numberOfMentions
        }
    }
}
