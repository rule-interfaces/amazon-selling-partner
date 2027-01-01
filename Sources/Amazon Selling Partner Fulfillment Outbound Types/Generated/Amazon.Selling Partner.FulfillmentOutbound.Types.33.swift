import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfDelivery: Hashable, Sendable, JSON.Coded {
        @Named("deliveryPhotoUrl")
        public var deliveryPhotoUrl: String?
        @Named("receivedBy")
        public var receivedBy: String?

        public init(deliveryPhotoUrl: String? = nil, receivedBy: String? = nil) {
            self.deliveryPhotoUrl = deliveryPhotoUrl
            self.receivedBy = receivedBy
        }
    }
}
