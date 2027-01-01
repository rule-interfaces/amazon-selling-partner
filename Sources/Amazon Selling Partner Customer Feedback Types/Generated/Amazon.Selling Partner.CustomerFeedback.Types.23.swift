import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChildAsinMetrics: Hashable, Sendable, JSON.Coded {
        @Named("mostMentions")
        public var mostMentions: Amazon.`Selling Partner`.CustomerFeedback.ChildAsinMentionMetrics?
        @Named("leastMentions")
        public var leastMentions: Amazon.`Selling Partner`.CustomerFeedback.ChildAsinMentionMetrics?

        public init(mostMentions: Amazon.`Selling Partner`.CustomerFeedback.ChildAsinMentionMetrics? = nil, leastMentions: Amazon.`Selling Partner`.CustomerFeedback.ChildAsinMentionMetrics? = nil) {
            self.mostMentions = mostMentions
            self.leastMentions = leastMentions
        }
    }
}
