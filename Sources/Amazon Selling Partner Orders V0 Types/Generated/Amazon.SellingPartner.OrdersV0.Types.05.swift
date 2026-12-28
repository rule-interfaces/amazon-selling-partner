public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderRegulatedInfoResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.OrdersV0.OrderRegulatedInfo?
        public var errors: [Amazon.SellingPartner.OrdersV0.Error]?

        public init(payload: Amazon.SellingPartner.OrdersV0.OrderRegulatedInfo? = nil, errors: [Amazon.SellingPartner.OrdersV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
