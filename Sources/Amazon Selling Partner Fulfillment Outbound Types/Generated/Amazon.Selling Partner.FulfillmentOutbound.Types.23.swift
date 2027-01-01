import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewProduct: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier
        @Named("perUnitDeclaredValue")
        public var perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutbound.Money?

        public init(productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier, perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutbound.Money? = nil) {
            self.productIdentifier = productIdentifier
            self.perUnitDeclaredValue = perUnitDeclaredValue
        }
    }
}
