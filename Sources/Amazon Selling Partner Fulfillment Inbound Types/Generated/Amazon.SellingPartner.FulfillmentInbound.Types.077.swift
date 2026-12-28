import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetails: Hashable, Sendable, JSON.Coded {
        @Named("ltlTrackingDetail")
        public var ltlTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.LtlTrackingDetail?
        @Named("spdTrackingDetail")
        public var spdTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.SpdTrackingDetail?

        public init(ltlTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.LtlTrackingDetail? = nil, spdTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.SpdTrackingDetail? = nil) {
            self.ltlTrackingDetail = ltlTrackingDetail
            self.spdTrackingDetail = spdTrackingDetail
        }
    }
}
