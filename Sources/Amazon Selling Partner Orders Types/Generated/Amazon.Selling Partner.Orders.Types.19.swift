import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryPreference: Hashable, Sendable, JSON.Coded {
        @Named("dropOffLocation")
        public var dropOffLocation: String?
        @Named("addressInstruction")
        public var addressInstruction: String?
        @Named("deliveryTime")
        public var deliveryTime: Amazon.`Selling Partner`.Orders.PreferredDeliveryTime?
        @Named("deliveryCapabilities")
        public var deliveryCapabilities: [String]?

        public init(
            dropOffLocation: String? = nil,
            addressInstruction: String? = nil,
            deliveryTime: Amazon.`Selling Partner`.Orders.PreferredDeliveryTime? = nil,
            deliveryCapabilities: [String]? = nil
        ) {
            self.dropOffLocation = dropOffLocation
            self.addressInstruction = addressInstruction
            self.deliveryTime = deliveryTime
            self.deliveryCapabilities = deliveryCapabilities
        }
    }
}
