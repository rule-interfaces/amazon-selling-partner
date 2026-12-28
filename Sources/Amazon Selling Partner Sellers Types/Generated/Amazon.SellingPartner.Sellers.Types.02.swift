public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Sellers.Account?
        public var errors: [Amazon.SellingPartner.Sellers.Error]?

        public init(payload: Amazon.SellingPartner.Sellers.Account? = nil, errors: [Amazon.SellingPartner.Sellers.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
