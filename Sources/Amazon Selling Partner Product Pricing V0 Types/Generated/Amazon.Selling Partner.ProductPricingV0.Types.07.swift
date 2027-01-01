import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        public var status: String
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("ASIN")
        public var asin: String?
        @Named("Product")
        public var product: Amazon.`Selling Partner`.ProductPricingV0.Product?

        public init(status: String, sellerSku: String? = nil, asin: String? = nil, product: Amazon.`Selling Partner`.ProductPricingV0.Product? = nil) {
            self.status = status
            self.sellerSku = sellerSku
            self.asin = asin
            self.product = product
        }
    }
}
