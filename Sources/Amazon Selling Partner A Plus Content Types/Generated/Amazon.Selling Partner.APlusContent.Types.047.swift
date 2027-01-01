import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumImageCarouselModule: Hashable, Sendable, JSON.Coded {
        @Named("carouselCards")
        public var carouselCards: [Amazon.`Selling Partner`.APlusContent.ImageCarouselPanels]
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var footer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            carouselCards: [Amazon.`Selling Partner`.APlusContent.ImageCarouselPanels],
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            footer: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.carouselCards = carouselCards
            self.headline = headline
            self.footer = footer
        }
    }
}
