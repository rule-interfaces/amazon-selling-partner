import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarrierTracking: Hashable, Sendable, JSON.Coded {
        @Named("carrierCode")
        public var carrierCode: String
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("trackingUrl")
        public var trackingUrl: String?

        public init(carrierCode: String, trackingNumber: String? = nil, trackingUrl: String? = nil) {
            self.carrierCode = carrierCode
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
        }
    }
}
