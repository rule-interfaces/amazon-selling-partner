import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSearchResults: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var pagination: Amazon.`Selling Partner`.CatalogItemsV2020.Pagination
        public var refinements: Amazon.`Selling Partner`.CatalogItemsV2020.Refinements
        public var items: [Amazon.`Selling Partner`.CatalogItemsV2020.Item]

        public init(
            numberOfResults: Int64,
            pagination: Amazon.`Selling Partner`.CatalogItemsV2020.Pagination,
            refinements: Amazon.`Selling Partner`.CatalogItemsV2020.Refinements,
            items: [Amazon.`Selling Partner`.CatalogItemsV2020.Item]
        ) {
            self.numberOfResults = numberOfResults
            self.pagination = pagination
            self.refinements = refinements
            self.items = items
        }
    }
}
