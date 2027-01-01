import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonProduct: Hashable, Sendable, JSON.Coded {
        public var position: Int64?
        @Named("productTitle")
        public var productTitle: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("productAsin")
        public var productAsin: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent?

        public init(
            position: Int64? = nil,
            productTitle: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            productAsin: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil,
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil
        ) {
            self.position = position
            self.productTitle = productTitle
            self.productAsin = productAsin
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
        }
    }
}
