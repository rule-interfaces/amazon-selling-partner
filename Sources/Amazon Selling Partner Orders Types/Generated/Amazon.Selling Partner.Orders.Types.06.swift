import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociatedOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String?
        @Named("associationType")
        public var associationType: String?

        public init(orderId: String? = nil, associationType: String? = nil) {
            self.orderId = orderId
            self.associationType = associationType
        }
    }
}
