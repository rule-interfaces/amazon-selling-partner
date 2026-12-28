import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpdTrackingDetail: Hashable, Sendable, JSON.Coded {
        @Named("spdTrackingItems")
        public var spdTrackingItems: [Amazon.SellingPartner.FulfillmentInbound.SpdTrackingItem]?

        public init(spdTrackingItems: [Amazon.SellingPartner.FulfillmentInbound.SpdTrackingItem]? = nil) {
            self.spdTrackingItems = spdTrackingItems
        }
    }
}
