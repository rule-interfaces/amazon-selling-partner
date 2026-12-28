import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSearchResults: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var items: [Amazon.SellingPartner.ListingsItems.Item]
        public var pagination: Amazon.SellingPartner.ListingsItems.Pagination?

        public init(numberOfResults: Int64, items: [Amazon.SellingPartner.ListingsItems.Item], pagination: Amazon.SellingPartner.ListingsItems.Pagination? = nil) {
            self.numberOfResults = numberOfResults
            self.items = items
            self.pagination = pagination
        }
    }
}
