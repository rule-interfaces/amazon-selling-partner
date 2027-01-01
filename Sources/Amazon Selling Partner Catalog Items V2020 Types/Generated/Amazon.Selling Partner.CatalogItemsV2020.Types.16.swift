public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSalesRank: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var rank: Int64
        public var link: String?

        public init(title: String, rank: Int64, link: String? = nil) {
            self.title = title
            self.rank = rank
            self.link = link
        }
    }
}
