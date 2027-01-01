import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginationResponse: Hashable, Sendable, JSON.Coded {
        @Named("totalResults")
        public var totalResults: Int64?

        public init(totalResults: Int64? = nil) {
            self.totalResults = totalResults
        }
    }
}
