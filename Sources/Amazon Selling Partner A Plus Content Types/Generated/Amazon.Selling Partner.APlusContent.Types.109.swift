import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsinImage: Hashable, Sendable, JSON.Coded {
        @Named("productAsin")
        public var productAsin: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("productImage")
        public var productImage: Amazon.`Selling Partner`.APlusContent.ImageComponent

        public init(productAsin: Amazon.`Selling Partner`.APlusContent.TextComponent, productImage: Amazon.`Selling Partner`.APlusContent.ImageComponent) {
            self.productAsin = productAsin
            self.productImage = productImage
        }
    }
}
