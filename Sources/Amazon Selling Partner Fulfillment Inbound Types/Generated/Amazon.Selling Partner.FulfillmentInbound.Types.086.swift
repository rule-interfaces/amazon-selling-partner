import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceDetail: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var fnsku: String?
        public var msku: String?
        @Named("taxDetails")
        public var taxDetails: Amazon.`Selling Partner`.FulfillmentInbound.TaxDetails?

        public init(asin: String? = nil, fnsku: String? = nil, msku: String? = nil, taxDetails: Amazon.`Selling Partner`.FulfillmentInbound.TaxDetails? = nil) {
            self.asin = asin
            self.fnsku = fnsku
            self.msku = msku
            self.taxDetails = taxDetails
        }
    }
}
