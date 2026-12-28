import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemTax: Hashable, Sendable, JSON.Coded {
        @Named("taxCalculationBreakdowns")
        public var taxCalculationBreakdowns: [Amazon.SellingPartner.Orders.ItemTaxCalculationBreakdown]?
        @Named("taxCollections")
        public var taxCollections: [Amazon.SellingPartner.Orders.ItemTaxCollection]?

        public init(taxCalculationBreakdowns: [Amazon.SellingPartner.Orders.ItemTaxCalculationBreakdown]? = nil, taxCollections: [Amazon.SellingPartner.Orders.ItemTaxCollection]? = nil) {
            self.taxCalculationBreakdowns = taxCalculationBreakdowns
            self.taxCollections = taxCollections
        }
    }
}
