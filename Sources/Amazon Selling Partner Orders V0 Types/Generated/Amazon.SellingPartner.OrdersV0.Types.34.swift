import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceTaxInfo: Hashable, Sendable, JSON.Coded {
        @Named("TaxClassifications")
        public var taxClassifications: [Amazon.SellingPartner.OrdersV0.TaxClassification]?

        public init(taxClassifications: [Amazon.SellingPartner.OrdersV0.TaxClassification]? = nil) {
            self.taxClassifications = taxClassifications
        }
    }
}
