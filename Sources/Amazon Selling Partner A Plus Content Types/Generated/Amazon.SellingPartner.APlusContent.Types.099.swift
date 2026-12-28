import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NavigationCarouselPanel: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        @Named("navText")
        public var navText: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent
        public var title: Amazon.SellingPartner.APlusContent.TextComponent?
        public var subtitle: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            position: Int64,
            navText: Amazon.SellingPartner.APlusContent.TextComponent,
            desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            title: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            subtitle: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            description: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.position = position
            self.navText = navText
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
            self.title = title
            self.subtitle = subtitle
            self.description = description
        }
    }
}
