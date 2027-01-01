import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpdTrackingDetailInput: Hashable, Sendable, JSON.Coded {
        @Named("spdTrackingItems")
        public var spdTrackingItems: [Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingItemInput]

        public init(spdTrackingItems: [Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingItemInput]) {
            self.spdTrackingItems = spdTrackingItems
        }
    }
}
