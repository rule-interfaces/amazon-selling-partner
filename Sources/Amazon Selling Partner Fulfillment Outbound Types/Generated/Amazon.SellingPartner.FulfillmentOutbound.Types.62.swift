import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPackagingService: Hashable, Sendable, JSON.Coded {
        @Named("packingSlip")
        public var packingSlip: Amazon.SellingPartner.FulfillmentOutbound.OrderPackingSlip?

        public init(packingSlip: Amazon.SellingPartner.FulfillmentOutbound.OrderPackingSlip? = nil) {
            self.packingSlip = packingSlip
        }
    }
}
