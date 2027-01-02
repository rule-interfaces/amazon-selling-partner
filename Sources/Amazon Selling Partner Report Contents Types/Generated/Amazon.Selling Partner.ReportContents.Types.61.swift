import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchQueryPerformanceSearchQueryData: Hashable, Sendable, JSON.Coded {
        @Named("searchQuery")
        public var searchQuery: String
        @Named("searchQueryScore")
        public var searchQueryScore: Int64
        @Named("searchQueryVolume")
        public var searchQueryVolume: Int64

        public init(searchQuery: String, searchQueryScore: Int64, searchQueryVolume: Int64) {
            self.searchQuery = searchQuery
            self.searchQueryScore = searchQueryScore
            self.searchQueryVolume = searchQueryVolume
        }
    }
}
