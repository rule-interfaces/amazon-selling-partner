import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDetails: Hashable, Sendable, JSON.Coded {
        @Named("declaredValue")
        public var declaredValue: Amazon.`Selling Partner`.FulfillmentInbound.Currency?
        @Named("hsnCode")
        public var hsnCode: String?
        @Named("taxRates")
        public var taxRates: [Amazon.`Selling Partner`.FulfillmentInbound.TaxRate]?

        public init(declaredValue: Amazon.`Selling Partner`.FulfillmentInbound.Currency? = nil, hsnCode: String? = nil, taxRates: [Amazon.`Selling Partner`.FulfillmentInbound.TaxRate]? = nil) {
            self.declaredValue = declaredValue
            self.hsnCode = hsnCode
            self.taxRates = taxRates
        }
    }
}
