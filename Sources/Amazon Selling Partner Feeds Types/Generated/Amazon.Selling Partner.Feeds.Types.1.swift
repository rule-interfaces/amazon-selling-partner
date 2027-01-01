import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeedsResponse: Hashable, Sendable, JSON.Coded {
        public var feeds: [Amazon.`Selling Partner`.Feeds.Feed]
        @Named("nextToken")
        public var nextToken: String?

        public init(feeds: [Amazon.`Selling Partner`.Feeds.Feed], nextToken: String? = nil) {
            self.feeds = feeds
            self.nextToken = nextToken
        }
    }
}
