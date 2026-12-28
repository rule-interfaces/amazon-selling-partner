import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeliveryWindowOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryWindowOptions")
        public var deliveryWindowOptions: [Amazon.SellingPartner.FulfillmentInbound.DeliveryWindowOption]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(deliveryWindowOptions: [Amazon.SellingPartner.FulfillmentInbound.DeliveryWindowOption], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.deliveryWindowOptions = deliveryWindowOptions
            self.pagination = pagination
        }
    }
}
