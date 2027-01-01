import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentTrackingResponse: Hashable, Sendable, JSON.Coded {
        @Named("trackingDetail")
        public var trackingDetail: Amazon.`Selling Partner`.Tracking.TrackingDetail

        public init(trackingDetail: Amazon.`Selling Partner`.Tracking.TrackingDetail) {
            self.trackingDetail = trackingDetail
        }
    }
}
