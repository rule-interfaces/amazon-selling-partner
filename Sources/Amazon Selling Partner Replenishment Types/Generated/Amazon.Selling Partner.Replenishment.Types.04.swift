public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOfferMetricsRequestPagination: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var offset: Int64

        public init(limit: Int64, offset: Int64) {
            self.limit = limit
            self.offset = offset
        }
    }
}
