import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDestination: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.SellingPartner.FulfillmentOutbound.Address
        @Named("deliveryNotes")
        public var deliveryNotes: String?
        @Named("dropOffLocation")
        public var dropOffLocation: Amazon.SellingPartner.FulfillmentOutbound.OrderDropOffLocation?

        public init(
            deliveryAddress: Amazon.SellingPartner.FulfillmentOutbound.Address,
            deliveryNotes: String? = nil,
            dropOffLocation: Amazon.SellingPartner.FulfillmentOutbound.OrderDropOffLocation? = nil
        ) {
            self.deliveryAddress = deliveryAddress
            self.deliveryNotes = deliveryNotes
            self.dropOffLocation = dropOffLocation
        }
    }
}
