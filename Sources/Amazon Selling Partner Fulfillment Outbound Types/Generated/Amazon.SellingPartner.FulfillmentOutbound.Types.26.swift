public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Constraint: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: String
        public var code: String
        public var details: [Amazon.SellingPartner.FulfillmentOutbound.ConstraintDetail]?

        public init(message: String, type: String, code: String, details: [Amazon.SellingPartner.FulfillmentOutbound.ConstraintDetail]? = nil) {
            self.message = message
            self.type = type
            self.code = code
            self.details = details
        }
    }
}
