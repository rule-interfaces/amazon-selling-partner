import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpdTrackingItemInput: Hashable, Sendable, JSON.Coded {
        @Named("boxId")
        public var boxId: String
        @Named("trackingId")
        public var trackingId: String

        public init(boxId: String, trackingId: String) {
            self.boxId = boxId
            self.trackingId = trackingId
        }
    }
}
