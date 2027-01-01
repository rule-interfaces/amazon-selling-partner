import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRate: Hashable, Sendable, JSON.Coded {
        @Named("cessRate")
        public var cessRate: JSON.Decimal?
        @Named("gstRate")
        public var gstRate: JSON.Decimal?
        @Named("taxType")
        public var taxType: String?

        public init(cessRate: JSON.Decimal? = nil, gstRate: JSON.Decimal? = nil, taxType: String? = nil) {
            self.cessRate = cessRate
            self.gstRate = gstRate
            self.taxType = taxType
        }
    }
}
