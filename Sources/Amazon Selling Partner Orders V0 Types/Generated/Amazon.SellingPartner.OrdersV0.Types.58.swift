import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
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
        public var measurement: Amazon.SellingPartner.OrdersV0.Measurement?

        public init(asin: String? = nil, quantityOrdered: Int64? = nil, sellerSku: String? = nil, title: String? = nil, measurement: Amazon.SellingPartner.OrdersV0.Measurement? = nil) {
            self.asin = asin
            self.quantityOrdered = quantityOrdered
            self.sellerSku = sellerSku
            self.title = title
            self.measurement = measurement
        }
    }
}
