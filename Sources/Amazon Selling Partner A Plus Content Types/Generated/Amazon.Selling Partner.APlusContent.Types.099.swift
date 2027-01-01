import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NavigationCarouselPanel: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        @Named("navText")
        public var navText: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var subtitle: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            position: Int64,
            navText: Amazon.`Selling Partner`.APlusContent.TextComponent,
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            subtitle: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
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
