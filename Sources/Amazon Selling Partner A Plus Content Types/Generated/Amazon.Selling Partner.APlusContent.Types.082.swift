import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeColumnComparisonProduct: Hashable, Sendable, JSON.Coded {
        public var position: Int64?
        @Named("productTitle")
        public var productTitle: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("productAsin")
        public var productAsin: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent?

        public init(
            position: Int64? = nil,
            productTitle: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            productAsin: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil
        ) {
            self.position = position
            self.productTitle = productTitle
            self.productAsin = productAsin
            self.image = image
        }
    }
}
