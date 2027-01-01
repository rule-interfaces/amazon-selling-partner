public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactionsV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var details: String?

        public init(code: String, message: String, details: String? = nil) {
            self.code = code
            self.message = message
            self.details = details
        }
    }
}
