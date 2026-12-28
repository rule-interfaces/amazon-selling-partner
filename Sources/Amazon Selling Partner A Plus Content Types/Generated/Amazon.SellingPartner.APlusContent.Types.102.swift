import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonProduct: Hashable, Sendable, JSON.Coded {
        public var position: Int64?
        @Named("productTitle")
        public var productTitle: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("productAsin")
        public var productAsin: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent?
        @Named("mobileImage")
        public var mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent?

        public init(
            position: Int64? = nil,
            productTitle: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            productAsin: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent? = nil,
            mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent? = nil
        ) {
            self.position = position
            self.productTitle = productTitle
            self.productAsin = productAsin
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
        }
    }
}
