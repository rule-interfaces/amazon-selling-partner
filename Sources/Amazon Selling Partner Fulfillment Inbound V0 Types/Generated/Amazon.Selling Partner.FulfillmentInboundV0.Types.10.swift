import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentItemsResult: Hashable, Sendable, JSON.Coded {
        @Named("ItemData")
        public var itemData: [Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentItem]?
        @Named("NextToken")
        public var nextToken: String?

        public init(itemData: [Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentItem]? = nil, nextToken: String? = nil) {
            self.itemData = itemData
            self.nextToken = nextToken
        }
    }
}
