public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPackingGroupItemsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.`Selling Partner`.FulfillmentInbound.Item]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(items: [Amazon.`Selling Partner`.FulfillmentInbound.Item], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.items = items
            self.pagination = pagination
        }
    }
}
