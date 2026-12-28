public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refinements: Hashable, Sendable, JSON.Coded {
        public var brands: [Amazon.SellingPartner.CatalogItems.BrandRefinement]
        public var classifications: [Amazon.SellingPartner.CatalogItems.ClassificationRefinement]

        public init(brands: [Amazon.SellingPartner.CatalogItems.BrandRefinement], classifications: [Amazon.SellingPartner.CatalogItems.ClassificationRefinement]) {
            self.brands = brands
            self.classifications = classifications
        }
    }
}
