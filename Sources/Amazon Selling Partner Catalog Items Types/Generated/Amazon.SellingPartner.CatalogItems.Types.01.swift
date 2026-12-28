import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSearchResults: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var items: [Amazon.SellingPartner.CatalogItems.Item]
        public var pagination: Amazon.SellingPartner.CatalogItems.Pagination?
        public var refinements: Amazon.SellingPartner.CatalogItems.Refinements?

        public init(
            numberOfResults: Int64,
            items: [Amazon.SellingPartner.CatalogItems.Item],
            pagination: Amazon.SellingPartner.CatalogItems.Pagination? = nil,
            refinements: Amazon.SellingPartner.CatalogItems.Refinements? = nil
        ) {
            self.numberOfResults = numberOfResults
            self.items = items
            self.pagination = pagination
            self.refinements = refinements
        }
    }
}
