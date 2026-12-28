import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumHeroVideoModule: Hashable, Sendable, JSON.Coded {
        @Named("heroVideo")
        public var heroVideo: Amazon.SellingPartner.APlusContent.VideoComponent
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var footer: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            heroVideo: Amazon.SellingPartner.APlusContent.VideoComponent,
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            footer: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.heroVideo = heroVideo
            self.headline = headline
            self.footer = footer
        }
    }
}
