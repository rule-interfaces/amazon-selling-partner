public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refinements: Hashable, Sendable, JSON.Coded {
        public var brands: [Amazon.`Selling Partner`.CatalogItemsV2020.BrandRefinement]
        public var classifications: [Amazon.`Selling Partner`.CatalogItemsV2020.ClassificationRefinement]

        public init(brands: [Amazon.`Selling Partner`.CatalogItemsV2020.BrandRefinement], classifications: [Amazon.`Selling Partner`.CatalogItemsV2020.ClassificationRefinement]) {
            self.brands = brands
            self.classifications = classifications
        }
    }
}
