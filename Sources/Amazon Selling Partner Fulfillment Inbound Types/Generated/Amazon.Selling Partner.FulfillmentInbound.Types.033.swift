import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetailsInput: Hashable, Sendable, JSON.Coded {
        @Named("ltlTrackingDetail")
        public var ltlTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.LtlTrackingDetailInput?
        @Named("spdTrackingDetail")
        public var spdTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingDetailInput?

        public init(
            ltlTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.LtlTrackingDetailInput? = nil,
            spdTrackingDetail: Amazon.`Selling Partner`.FulfillmentInbound.SpdTrackingDetailInput? = nil
        ) {
            self.ltlTrackingDetail = ltlTrackingDetail
            self.spdTrackingDetail = spdTrackingDetail
        }
    }
}
