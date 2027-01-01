import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDisplayGroupSalesRank: Hashable, Sendable, JSON.Coded {
        @Named("websiteDisplayGroup")
        public var websiteDisplayGroup: String
        public var title: String
        public var rank: Int64
        public var link: String?

        public init(websiteDisplayGroup: String, title: String, rank: Int64, link: String? = nil) {
            self.websiteDisplayGroup = websiteDisplayGroup
            self.title = title
            self.rank = rank
            self.link = link
        }
    }
}
