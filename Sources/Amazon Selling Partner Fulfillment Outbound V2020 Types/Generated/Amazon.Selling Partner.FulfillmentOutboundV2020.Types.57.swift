import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureSku: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String?
        @Named("fnSku")
        public var fnSku: String?
        public var asin: String?
        @Named("skuCount")
        public var skuCount: Int64?
        @Named("overlappingSkus")
        public var overlappingSkus: [String]?

        public init(sellerSku: String? = nil, fnSku: String? = nil, asin: String? = nil, skuCount: Int64? = nil, overlappingSkus: [String]? = nil) {
            self.sellerSku = sellerSku
            self.fnSku = fnSku
            self.asin = asin
            self.skuCount = skuCount
            self.overlappingSkus = overlappingSkus
        }
    }
}
