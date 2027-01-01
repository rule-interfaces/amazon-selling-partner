import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetails: Hashable, Sendable, JSON.Coded {
        @Named("ltlTrackingDetail")
        public var ltlTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.LtlTrackingDetail?
        @Named("spdTrackingDetail")
        public var spdTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingDetail?

        public init(ltlTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.LtlTrackingDetail? = nil, spdTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingDetail? = nil) {
            self.ltlTrackingDetail = ltlTrackingDetail
            self.spdTrackingDetail = spdTrackingDetail
        }
    }
}
