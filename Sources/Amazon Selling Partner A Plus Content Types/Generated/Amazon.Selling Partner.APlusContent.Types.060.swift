import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryImageWithLogoModule: Hashable, Sendable, JSON.Coded {
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
            self.title = title
            self.description = description
        }
    }
}
