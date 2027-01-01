import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDestination: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.`Selling Partner`.FulfillmentOutbound.Address
        @Named("deliveryNotes")
        public var deliveryNotes: String?
        @Named("dropOffLocation")
        public var dropOffLocation: Amazon.`Selling Partner`.FulfillmentOutbound.OrderDropOffLocation?

        public init(
            deliveryAddress: Amazon.`Selling Partner`.FulfillmentOutbound.Address,
            deliveryNotes: String? = nil,
            dropOffLocation: Amazon.`Selling Partner`.FulfillmentOutbound.OrderDropOffLocation? = nil
        ) {
            self.deliveryAddress = deliveryAddress
            self.deliveryNotes = deliveryNotes
            self.dropOffLocation = dropOffLocation
        }
    }
}
