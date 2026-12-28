import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageCarouselPanel: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent
        public var title: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("buttonText")
        public var buttonText: Amazon.SellingPartner.APlusContent.TextComponent?
        public var asin: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            position: Int64,
            desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            title: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            buttonText: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            asin: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            description: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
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
