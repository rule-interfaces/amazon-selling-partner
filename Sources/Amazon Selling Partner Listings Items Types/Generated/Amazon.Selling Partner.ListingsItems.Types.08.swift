import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentAvailability: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentChannelCode")
        public var fulfillmentChannelCode: String
        public var quantity: Int64?

        public init(fulfillmentChannelCode: String, quantity: Int64? = nil) {
            self.fulfillmentChannelCode = fulfillmentChannelCode
            self.quantity = quantity
        }
    }
}
