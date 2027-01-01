import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSearchResults: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var items: [Amazon.`Selling Partner`.CatalogItems.Item]
        public var pagination: Amazon.`Selling Partner`.CatalogItems.Pagination?
        public var refinements: Amazon.`Selling Partner`.CatalogItems.Refinements?

        public init(
            numberOfResults: Int64,
            items: [Amazon.`Selling Partner`.CatalogItems.Item],
            pagination: Amazon.`Selling Partner`.CatalogItems.Pagination? = nil,
            refinements: Amazon.`Selling Partner`.CatalogItems.Refinements? = nil
        ) {
            self.numberOfResults = numberOfResults
            self.items = items
            self.pagination = pagination
            self.refinements = refinements
        }
    }
}
