import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxWithheldComponent: Hashable, Sendable, JSON.Coded {
        @Named("TaxCollectionModel")
        public var taxCollectionModel: String?
        @Named("TaxesWithheld")
        public var taxesWithheld: [Amazon.SellingPartner.FinancesV0.ChargeComponent]?

        public init(taxCollectionModel: String? = nil, taxesWithheld: [Amazon.SellingPartner.FinancesV0.ChargeComponent]? = nil) {
            self.taxCollectionModel = taxCollectionModel
            self.taxesWithheld = taxesWithheld
        }
    }
}
