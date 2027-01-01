import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFullBackgroundImageModule: Hashable, Sendable, JSON.Coded {
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var footer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            footer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
            self.headline = headline
            self.footer = footer
        }
    }
}
