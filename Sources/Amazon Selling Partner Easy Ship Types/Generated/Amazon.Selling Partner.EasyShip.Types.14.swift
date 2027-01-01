import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetails: Hashable, Sendable, JSON.Coded {
        @Named("trackingId")
        public var trackingId: String?

        public init(trackingId: String? = nil) {
            self.trackingId = trackingId
        }
    }
}
