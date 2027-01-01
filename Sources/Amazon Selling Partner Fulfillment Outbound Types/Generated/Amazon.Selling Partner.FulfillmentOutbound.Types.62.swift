import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPackagingService: Hashable, Sendable, JSON.Coded {
        @Named("packingSlip")
        public var packingSlip: Amazon.`Selling Partner`.FulfillmentOutbound.OrderPackingSlip?

        public init(packingSlip: Amazon.`Selling Partner`.FulfillmentOutbound.OrderPackingSlip? = nil) {
            self.packingSlip = packingSlip
        }
    }
}
