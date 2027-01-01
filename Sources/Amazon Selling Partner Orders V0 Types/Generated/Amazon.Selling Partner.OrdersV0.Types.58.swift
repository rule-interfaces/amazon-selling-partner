import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubstitutionOption: Hashable, Sendable, JSON.Coded {
        @Named("ASIN")
        public var asin: String?
        @Named("QuantityOrdered")
        public var quantityOrdered: Int64?
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("Title")
        public var title: String?
        @Named("Measurement")
        public var measurement: Amazon.`Selling Partner`.OrdersV0.Measurement?

        public init(asin: String? = nil, quantityOrdered: Int64? = nil, sellerSku: String? = nil, title: String? = nil, measurement: Amazon.`Selling Partner`.OrdersV0.Measurement? = nil) {
            self.asin = asin
            self.quantityOrdered = quantityOrdered
            self.sellerSku = sellerSku
            self.title = title
            self.measurement = measurement
        }
    }
}
