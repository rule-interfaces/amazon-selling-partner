import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeliveryWindowOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryWindowOptions")
        public var deliveryWindowOptions: [Amazon.`Selling Partner`.FulfillmentInbound.DeliveryWindowOption]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(deliveryWindowOptions: [Amazon.`Selling Partner`.FulfillmentInbound.DeliveryWindowOption], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.deliveryWindowOptions = deliveryWindowOptions
            self.pagination = pagination
        }
    }
}
