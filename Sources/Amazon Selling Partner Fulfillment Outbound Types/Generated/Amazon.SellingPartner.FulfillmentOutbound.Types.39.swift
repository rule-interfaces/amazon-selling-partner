public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        public var services: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemServices?

        public init(services: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemServices? = nil) {
            self.services = services
        }
    }
}
