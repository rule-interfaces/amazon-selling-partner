import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("shippingMode")
        public var shippingMode: String?
        @Named("shippingSolution")
        public var shippingSolution: String?

        public init(shippingMode: String? = nil, shippingSolution: String? = nil) {
            self.shippingMode = shippingMode
            self.shippingSolution = shippingSolution
        }
    }
}
