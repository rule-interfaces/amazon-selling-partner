import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDetails: Hashable, Sendable, JSON.Coded {
        @Named("declaredValue")
        public var declaredValue: Amazon.SellingPartner.FulfillmentInbound.Currency?
        @Named("hsnCode")
        public var hsnCode: String?
        @Named("taxRates")
        public var taxRates: [Amazon.SellingPartner.FulfillmentInbound.TaxRate]?

        public init(declaredValue: Amazon.SellingPartner.FulfillmentInbound.Currency? = nil, hsnCode: String? = nil, taxRates: [Amazon.SellingPartner.FulfillmentInbound.TaxRate]? = nil) {
            self.declaredValue = declaredValue
            self.hsnCode = hsnCode
            self.taxRates = taxRates
        }
    }
}
