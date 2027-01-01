import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSubstitutionOption: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        @Named("quantityOrdered")
        public var quantityOrdered: Int64?
        @Named("sellerSku")
        public var sellerSku: String?
        public var title: String?
        public var measurement: Amazon.`Selling Partner`.Orders.Measurement?

        public init(asin: String? = nil, quantityOrdered: Int64? = nil, sellerSku: String? = nil, title: String? = nil, measurement: Amazon.`Selling Partner`.Orders.Measurement? = nil) {
            self.asin = asin
            self.quantityOrdered = quantityOrdered
            self.sellerSku = sellerSku
            self.title = title
            self.measurement = measurement
        }
    }
}
