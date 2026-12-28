import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChildAsinMetrics: Hashable, Sendable, JSON.Coded {
        @Named("mostMentions")
        public var mostMentions: Amazon.SellingPartner.CustomerFeedback.ChildAsinMentionMetrics?
        @Named("leastMentions")
        public var leastMentions: Amazon.SellingPartner.CustomerFeedback.ChildAsinMentionMetrics?

        public init(mostMentions: Amazon.SellingPartner.CustomerFeedback.ChildAsinMentionMetrics? = nil, leastMentions: Amazon.SellingPartner.CustomerFeedback.ChildAsinMentionMetrics? = nil) {
            self.mostMentions = mostMentions
            self.leastMentions = leastMentions
        }
    }
}
