public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refinements: Hashable, Sendable, JSON.Coded {
        public var brands: [Amazon.`Selling Partner`.CatalogItems.BrandRefinement]
        public var classifications: [Amazon.`Selling Partner`.CatalogItems.ClassificationRefinement]

        public init(brands: [Amazon.`Selling Partner`.CatalogItems.BrandRefinement], classifications: [Amazon.`Selling Partner`.CatalogItems.ClassificationRefinement]) {
            self.brands = brands
            self.classifications = classifications
        }
    }
}
