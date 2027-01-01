import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeatureSkuResult: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("featureName")
        public var featureName: String
        @Named("isEligible")
        public var isEligible: Bool
        @Named("ineligibleReasons")
        public var ineligibleReasons: [String]?
        @Named("sellerSku")
        public var sellerSku: String?
        @Named("fnSku")
        public var fnSku: String?
        public var asin: String?
        @Named("skuCount")
        public var skuCount: Int64?

        public init(
            marketplaceId: String,
            featureName: String,
            isEligible: Bool,
            ineligibleReasons: [String]? = nil,
            sellerSku: String? = nil,
            fnSku: String? = nil,
            asin: String? = nil,
            skuCount: Int64? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.featureName = featureName
            self.isEligible = isEligible
            self.ineligibleReasons = ineligibleReasons
            self.sellerSku = sellerSku
            self.fnSku = fnSku
            self.asin = asin
            self.skuCount = skuCount
        }
    }
}
