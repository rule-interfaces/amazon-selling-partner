public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPackingGroupItemsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.SellingPartner.FulfillmentInbound.Item]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(items: [Amazon.SellingPartner.FulfillmentInbound.Item], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.items = items
            self.pagination = pagination
        }
    }
}
