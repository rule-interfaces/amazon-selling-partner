import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemTax: Hashable, Sendable, JSON.Coded {
        @Named("taxCalculationBreakdowns")
        public var taxCalculationBreakdowns: [Amazon.`Selling Partner`.Orders.ItemTaxCalculationBreakdown]?
        @Named("taxCollections")
        public var taxCollections: [Amazon.`Selling Partner`.Orders.ItemTaxCollection]?

        public init(taxCalculationBreakdowns: [Amazon.`Selling Partner`.Orders.ItemTaxCalculationBreakdown]? = nil, taxCollections: [Amazon.`Selling Partner`.Orders.ItemTaxCollection]? = nil) {
            self.taxCalculationBreakdowns = taxCalculationBreakdowns
            self.taxCollections = taxCollections
        }
    }
}
