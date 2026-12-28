import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewProduct: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier
        @Named("perUnitDeclaredValue")
        public var perUnitDeclaredValue: Amazon.SellingPartner.FulfillmentOutbound.Money?

        public init(productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier, perUnitDeclaredValue: Amazon.SellingPartner.FulfillmentOutbound.Money? = nil) {
            self.productIdentifier = productIdentifier
            self.perUnitDeclaredValue = perUnitDeclaredValue
        }
    }
}
