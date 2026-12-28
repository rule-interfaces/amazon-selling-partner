import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.DataKiosk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueriesResponse: Hashable, Sendable, JSON.Coded {
        public var queries: [Amazon.SellingPartner.DataKiosk.Query]
        public var pagination: Amazon.SellingPartner.DataKiosk.GetQueriesResponse.Pagination?

        public init(queries: [Amazon.SellingPartner.DataKiosk.Query], pagination: Amazon.SellingPartner.DataKiosk.GetQueriesResponse.Pagination? = nil) {
            self.queries = queries
            self.pagination = pagination
        }
    }
}

extension Amazon.SellingPartner.DataKiosk.GetQueriesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?

        public init(nextToken: String? = nil) {
            self.nextToken = nextToken
        }
    }
}
