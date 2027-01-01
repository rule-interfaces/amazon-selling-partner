import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemClassificationSalesRank: Hashable, Sendable, JSON.Coded {
        @Named("classificationId")
        public var classificationId: String
        public var title: String
        public var rank: Int64
        public var link: String?

        public init(classificationId: String, title: String, rank: Int64, link: String? = nil) {
            self.classificationId = classificationId
            self.title = title
            self.rank = rank
            self.link = link
        }
    }
}
