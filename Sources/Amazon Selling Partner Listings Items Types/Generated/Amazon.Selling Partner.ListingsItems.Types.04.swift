import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSearchResults: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var items: [Amazon.`Selling Partner`.ListingsItems.Item]
        public var pagination: Amazon.`Selling Partner`.ListingsItems.Pagination?

        public init(numberOfResults: Int64, items: [Amazon.`Selling Partner`.ListingsItems.Item], pagination: Amazon.`Selling Partner`.ListingsItems.Pagination? = nil) {
            self.numberOfResults = numberOfResults
            self.items = items
            self.pagination = pagination
        }
    }
}
