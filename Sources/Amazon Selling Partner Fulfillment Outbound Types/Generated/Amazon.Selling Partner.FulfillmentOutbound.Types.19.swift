import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderAcceptedResponse: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        public var status: String

        public init(orderId: String, status: String) {
            self.orderId = orderId
            self.status = status
        }
    }
}
