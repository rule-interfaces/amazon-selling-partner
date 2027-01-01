import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFeedResponse: Hashable, Sendable, JSON.Coded {
        @Named("feedId")
        public var feedId: String

        public init(feedId: String) {
            self.feedId = feedId
        }
    }
}
