import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAllFulfillmentOrdersResult: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("fulfillmentOrders")
        public var fulfillmentOrders: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder]?

        public init(nextToken: String? = nil, fulfillmentOrders: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentOrder]? = nil) {
            self.nextToken = nextToken
            self.fulfillmentOrders = fulfillmentOrders
        }
    }
}
