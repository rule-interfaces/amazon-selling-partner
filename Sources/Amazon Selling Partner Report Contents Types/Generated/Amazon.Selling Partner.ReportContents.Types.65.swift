import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchQueryPerformanceSearchQueryPerformancePurchaseData: Hashable, Sendable, JSON.Coded {
        @Named("totalPurchaseCount")
        public var totalPurchaseCount: Int64
        @Named("totalPurchaseRate")
        public var totalPurchaseRate: JSON.Decimal
        @Named("asinPurchaseCount")
        public var asinPurchaseCount: Int64
        @Named("asinPurchaseShare")
        public var asinPurchaseShare: JSON.Decimal
        @Named("totalMedianPurchasePrice")
        public var totalMedianPurchasePrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount
        @Named("asinMedianPurchasePrice")
        public var asinMedianPurchasePrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount
        @Named("totalSameDayShippingPurchaseCount")
        public var totalSameDayShippingPurchaseCount: Int64
        @Named("totalOneDayShippingPurchaseCount")
        public var totalOneDayShippingPurchaseCount: Int64
        @Named("totalTwoDayShippingPurchaseCount")
        public var totalTwoDayShippingPurchaseCount: Int64

        public init(
            totalPurchaseCount: Int64,
            totalPurchaseRate: JSON.Decimal,
            asinPurchaseCount: Int64,
            asinPurchaseShare: JSON.Decimal,
            totalMedianPurchasePrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount,
            asinMedianPurchasePrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount,
            totalSameDayShippingPurchaseCount: Int64,
            totalOneDayShippingPurchaseCount: Int64,
            totalTwoDayShippingPurchaseCount: Int64
        ) {
            self.totalPurchaseCount = totalPurchaseCount
            self.totalPurchaseRate = totalPurchaseRate
            self.asinPurchaseCount = asinPurchaseCount
            self.asinPurchaseShare = asinPurchaseShare
            self.totalMedianPurchasePrice = totalMedianPurchasePrice
            self.asinMedianPurchasePrice = asinMedianPurchasePrice
            self.totalSameDayShippingPurchaseCount = totalSameDayShippingPurchaseCount
            self.totalOneDayShippingPurchaseCount = totalOneDayShippingPurchaseCount
            self.totalTwoDayShippingPurchaseCount = totalTwoDayShippingPurchaseCount
        }
    }
}
