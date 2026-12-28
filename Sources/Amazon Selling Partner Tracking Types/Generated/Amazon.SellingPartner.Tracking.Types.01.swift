import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentTrackingResponse: Hashable, Sendable, JSON.Coded {
        @Named("trackingDetail")
        public var trackingDetail: Amazon.SellingPartner.Tracking.TrackingDetail

        public init(trackingDetail: Amazon.SellingPartner.Tracking.TrackingDetail) {
            self.trackingDetail = trackingDetail
        }
    }
}
