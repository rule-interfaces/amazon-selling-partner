import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Money: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String
        public var value: String

        public init(currencyCode: String, value: String) {
            self.currencyCode = currencyCode
            self.value = value
        }
    }
}
