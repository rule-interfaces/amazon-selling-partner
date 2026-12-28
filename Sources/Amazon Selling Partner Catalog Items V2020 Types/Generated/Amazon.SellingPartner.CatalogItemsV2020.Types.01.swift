import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSearchResults: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var pagination: Amazon.SellingPartner.CatalogItemsV2020.Pagination
        public var refinements: Amazon.SellingPartner.CatalogItemsV2020.Refinements
        public var items: [Amazon.SellingPartner.CatalogItemsV2020.Item]

        public init(
            numberOfResults: Int64,
            pagination: Amazon.SellingPartner.CatalogItemsV2020.Pagination,
            refinements: Amazon.SellingPartner.CatalogItemsV2020.Refinements,
            items: [Amazon.SellingPartner.CatalogItemsV2020.Item]
        ) {
            self.numberOfResults = numberOfResults
            self.pagination = pagination
            self.refinements = refinements
            self.items = items
        }
    }
}
