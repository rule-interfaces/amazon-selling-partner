import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceCartAddData: Hashable, Sendable, JSON.Coded {
        @Named("cartAddCount")
        public var cartAddCount: Int64
        @Named("cartAddedMedianPrice")
        public var cartAddedMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount
        @Named("sameDayShippingCartAddCount")
        public var sameDayShippingCartAddCount: Int64
        @Named("oneDayShippingCartAddCount")
        public var oneDayShippingCartAddCount: Int64
        @Named("twoDayShippingCartAddCount")
        public var twoDayShippingCartAddCount: Int64

        public init(
            cartAddCount: Int64,
            cartAddedMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount,
            sameDayShippingCartAddCount: Int64,
            oneDayShippingCartAddCount: Int64,
            twoDayShippingCartAddCount: Int64
        ) {
            self.cartAddCount = cartAddCount
            self.cartAddedMedianPrice = cartAddedMedianPrice
            self.sameDayShippingCartAddCount = sameDayShippingCartAddCount
            self.oneDayShippingCartAddCount = oneDayShippingCartAddCount
            self.twoDayShippingCartAddCount = twoDayShippingCartAddCount
        }
    }
}
