public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTransactionsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Finances.TransactionsPayload?

        public init(payload: Amazon.SellingPartner.Finances.TransactionsPayload? = nil) {
            self.payload = payload
        }
    }
}
