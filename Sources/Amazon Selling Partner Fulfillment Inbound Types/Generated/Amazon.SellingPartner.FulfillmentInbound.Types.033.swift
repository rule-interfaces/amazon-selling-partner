import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetailsInput: Hashable, Sendable, JSON.Coded {
        @Named("ltlTrackingDetail")
        public var ltlTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.LtlTrackingDetailInput?
        @Named("spdTrackingDetail")
        public var spdTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.SpdTrackingDetailInput?

        public init(
            ltlTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.LtlTrackingDetailInput? = nil,
            spdTrackingDetail: Amazon.SellingPartner.FulfillmentInbound.SpdTrackingDetailInput? = nil
        ) {
            self.ltlTrackingDetail = ltlTrackingDetail
            self.spdTrackingDetail = spdTrackingDetail
        }
    }
}
