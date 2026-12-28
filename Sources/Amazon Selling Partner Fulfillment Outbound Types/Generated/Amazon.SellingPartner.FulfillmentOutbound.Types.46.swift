public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConstraintDetail: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: String

        public init(type: String, value: String) {
            self.type = type
            self.value = value
        }
    }
}
