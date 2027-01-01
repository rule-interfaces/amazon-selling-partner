public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitAcknowledgementResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorOrders.TransactionId?
        public var errors: [Amazon.`Selling Partner`.VendorOrders.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorOrders.TransactionId? = nil, errors: [Amazon.`Selling Partner`.VendorOrders.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
