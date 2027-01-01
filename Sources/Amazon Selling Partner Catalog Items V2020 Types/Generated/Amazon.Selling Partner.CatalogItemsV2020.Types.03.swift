import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("previousToken")
        public var previousToken: String?

        public init(nextToken: String? = nil, previousToken: String? = nil) {
            self.nextToken = nextToken
            self.previousToken = previousToken
        }
    }
}
