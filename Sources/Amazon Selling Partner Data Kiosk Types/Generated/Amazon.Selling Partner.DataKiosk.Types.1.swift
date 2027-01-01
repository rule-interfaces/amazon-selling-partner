import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueriesResponse: Hashable, Sendable, JSON.Coded {
        public var queries: [Amazon.`Selling Partner`.DataKiosk.Query]
        public var pagination: Amazon.`Selling Partner`.DataKiosk.GetQueriesResponse.Pagination?

        public init(queries: [Amazon.`Selling Partner`.DataKiosk.Query], pagination: Amazon.`Selling Partner`.DataKiosk.GetQueriesResponse.Pagination? = nil) {
            self.queries = queries
            self.pagination = pagination
        }
    }
}

extension Amazon.`Selling Partner`.DataKiosk.GetQueriesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?

        public init(nextToken: String? = nil) {
            self.nextToken = nextToken
        }
    }
}
