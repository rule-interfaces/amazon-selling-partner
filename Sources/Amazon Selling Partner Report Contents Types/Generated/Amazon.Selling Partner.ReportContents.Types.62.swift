import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchQueryPerformanceSearchQueryPerformanceImpressionData: Hashable, Sendable, JSON.Coded {
        @Named("totalQueryImpressionCount")
        public var totalQueryImpressionCount: Int64
        @Named("asinImpressionCount")
        public var asinImpressionCount: Int64
        @Named("asinImpressionShare")
        public var asinImpressionShare: JSON.Decimal

        public init(totalQueryImpressionCount: Int64, asinImpressionCount: Int64, asinImpressionShare: JSON.Decimal) {
            self.totalQueryImpressionCount = totalQueryImpressionCount
            self.asinImpressionCount = asinImpressionCount
            self.asinImpressionShare = asinImpressionShare
        }
    }
}
