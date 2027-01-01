import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpdTrackingItem: Hashable, Sendable, JSON.Coded {
        @Named("boxId")
        public var boxId: String?
        @Named("trackingId")
        public var trackingId: String?
        @Named("trackingNumberValidationStatus")
        public var trackingNumberValidationStatus: String?

        public init(boxId: String? = nil, trackingId: String? = nil, trackingNumberValidationStatus: String? = nil) {
            self.boxId = boxId
            self.trackingId = trackingId
            self.trackingNumberValidationStatus = trackingNumberValidationStatus
        }
    }
}
