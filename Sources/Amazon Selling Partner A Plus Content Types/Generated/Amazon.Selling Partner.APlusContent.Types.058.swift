import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumHeroVideoModule: Hashable, Sendable, JSON.Coded {
        @Named("heroVideo")
        public var heroVideo: Amazon.`Selling Partner`.APlusContent.VideoComponent
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var footer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            heroVideo: Amazon.`Selling Partner`.APlusContent.VideoComponent,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            footer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.heroVideo = heroVideo
            self.headline = headline
            self.footer = footer
        }
    }
}
