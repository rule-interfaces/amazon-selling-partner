public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refinements: Hashable, Sendable, JSON.Coded {
        public var brands: [Amazon.SellingPartner.CatalogItemsV2020.BrandRefinement]
        public var classifications: [Amazon.SellingPartner.CatalogItemsV2020.ClassificationRefinement]

        public init(brands: [Amazon.SellingPartner.CatalogItemsV2020.BrandRefinement], classifications: [Amazon.SellingPartner.CatalogItemsV2020.ClassificationRefinement]) {
            self.brands = brands
            self.classifications = classifications
        }
    }
}
