import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceTaxInfo: Hashable, Sendable, JSON.Coded {
        @Named("CompanyLegalName")
        public var companyLegalName: String?
        @Named("TaxingRegion")
        public var taxingRegion: String?
        @Named("TaxClassifications")
        public var taxClassifications: [Amazon.`Selling Partner`.ShipmentInvoicing.TaxClassification]?

        public init(companyLegalName: String? = nil, taxingRegion: String? = nil, taxClassifications: [Amazon.`Selling Partner`.ShipmentInvoicing.TaxClassification]? = nil) {
            self.companyLegalName = companyLegalName
            self.taxingRegion = taxingRegion
            self.taxClassifications = taxClassifications
        }
    }
}
