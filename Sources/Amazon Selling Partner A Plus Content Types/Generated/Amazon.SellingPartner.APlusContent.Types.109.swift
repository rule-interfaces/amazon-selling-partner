import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsinImage: Hashable, Sendable, JSON.Coded {
        @Named("productAsin")
        public var productAsin: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("productImage")
        public var productImage: Amazon.SellingPartner.APlusContent.ImageComponent

        public init(productAsin: Amazon.SellingPartner.APlusContent.TextComponent, productImage: Amazon.SellingPartner.APlusContent.ImageComponent) {
            self.productAsin = productAsin
            self.productImage = productImage
        }
    }
}
