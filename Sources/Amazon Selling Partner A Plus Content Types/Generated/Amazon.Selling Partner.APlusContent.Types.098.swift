import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageCarouselPanel: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("buttonText")
        public var buttonText: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var asin: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            position: Int64,
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            buttonText: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            asin: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.position = position
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
            self.title = title
            self.buttonText = buttonText
            self.asin = asin
            self.description = description
        }
    }
}
