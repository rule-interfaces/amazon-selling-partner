import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFullBackgroundImageModule: Hashable, Sendable, JSON.Coded {
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var footer: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            footer: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
            self.headline = headline
            self.footer = footer
        }
    }
}
