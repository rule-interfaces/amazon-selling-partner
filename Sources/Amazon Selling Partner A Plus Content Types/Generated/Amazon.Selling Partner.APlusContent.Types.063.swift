import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryAboutModule: Hashable, Sendable, JSON.Coded {
        @Named("logoImage")
        public var logoImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var slogan: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            logoImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            slogan: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.logoImage = logoImage
            self.title = title
            self.slogan = slogan
        }
    }
}
