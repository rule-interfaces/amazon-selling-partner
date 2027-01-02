import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedCarrierTracking: Hashable, Sendable, JSON.Coded {
        @Named("trackingNumber")
        public var trackingNumber: String
        @Named("carrierCode")
        public var carrierCode: String?

        public init(trackingNumber: String, carrierCode: String? = nil) {
            self.trackingNumber = trackingNumber
            self.carrierCode = carrierCode
        }
    }
}
