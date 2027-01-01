import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandRefinement: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        @Named("brandName")
        public var brandName: String

        public init(numberOfResults: Int64, brandName: String) {
            self.numberOfResults = numberOfResults
            self.brandName = brandName
        }
    }
}
