import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryAboutModule: Hashable, Sendable, JSON.Coded {
        @Named("logoImage")
        public var logoImage: Amazon.SellingPartner.APlusContent.ImageComponent
        public var title: Amazon.SellingPartner.APlusContent.TextComponent?
        public var slogan: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            logoImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            title: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            slogan: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.logoImage = logoImage
            self.title = title
            self.slogan = slogan
        }
    }
}
