public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Shipping.Account?
        public var errors: [Amazon.SellingPartner.Shipping.Error]?

        public init(payload: Amazon.SellingPartner.Shipping.Account? = nil, errors: [Amazon.SellingPartner.Shipping.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
