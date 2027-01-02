import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrderStatusMoney: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String
        public var amount: String
        @Rest
        public var additional: [String: JSON]

        public init(currencyCode: String, amount: String, additional: [String: JSON] = [:]) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.additional = additional
        }
    }
}
