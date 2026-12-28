import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.DataKiosk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String

        public init(queryId: String) {
            self.queryId = queryId
        }
    }
}
