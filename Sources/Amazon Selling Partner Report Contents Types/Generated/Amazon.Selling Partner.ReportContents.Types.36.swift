import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchTermsDetailsByDepartmentAndSearchTerm: Hashable, Sendable, JSON.Coded {
        @Named("departmentName")
        public var departmentName: String
        @Named("searchTerm")
        public var searchTerm: String
        @Named("searchFrequencyRank")
        public var searchFrequencyRank: Int64
        @Named("clickedAsin")
        public var clickedAsin: String
        @Named("clickShareRank")
        public var clickShareRank: Int64
        @Named("clickShare")
        public var clickShare: JSON.Decimal
        @Named("conversionShare")
        public var conversionShare: JSON.Decimal

        public init(departmentName: String, searchTerm: String, searchFrequencyRank: Int64, clickedAsin: String, clickShareRank: Int64, clickShare: JSON.Decimal, conversionShare: JSON.Decimal) {
            self.departmentName = departmentName
            self.searchTerm = searchTerm
            self.searchFrequencyRank = searchFrequencyRank
            self.clickedAsin = clickedAsin
            self.clickShareRank = clickShareRank
            self.clickShare = clickShare
            self.conversionShare = conversionShare
        }
    }
}
