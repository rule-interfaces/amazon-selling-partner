import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpdTrackingDetail: Hashable, Sendable, JSON.Coded {
        @Named("spdTrackingItems")
        public var spdTrackingItems: [Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingItem]?

        public init(spdTrackingItems: [Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingItem]? = nil) {
            self.spdTrackingItems = spdTrackingItems
        }
    }
}
