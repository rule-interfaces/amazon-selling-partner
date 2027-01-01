import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesChannel: Hashable, Sendable, JSON.Coded {
        @Named("channelName")
        public var channelName: String
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("marketplaceName")
        public var marketplaceName: String?

        public init(channelName: String, marketplaceId: String? = nil, marketplaceName: String? = nil) {
            self.channelName = channelName
            self.marketplaceId = marketplaceId
            self.marketplaceName = marketplaceName
        }
    }
}
