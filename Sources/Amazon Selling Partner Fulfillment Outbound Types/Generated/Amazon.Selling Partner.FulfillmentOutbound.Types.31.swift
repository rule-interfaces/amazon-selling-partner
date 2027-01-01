import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonTracking: Hashable, Sendable, JSON.Coded {
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("trackingUrl")
        public var trackingUrl: String?

        public init(trackingNumber: String? = nil, trackingUrl: String? = nil) {
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
        }
    }
}
