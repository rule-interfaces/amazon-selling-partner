public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Incentive: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var target: String
        public var type: String
        public var value: Amazon.SellingPartner.FulfillmentInbound.Currency

        public init(description: String, target: String, type: String, value: Amazon.SellingPartner.FulfillmentInbound.Currency) {
            self.description = description
            self.target = target
            self.type = type
            self.value = value
        }
    }
}
