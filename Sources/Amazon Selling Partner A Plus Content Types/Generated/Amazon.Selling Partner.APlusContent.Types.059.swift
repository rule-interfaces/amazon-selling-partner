import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumVideoImageCarouselModule: Hashable, Sendable, JSON.Coded {
        @Named("carouselCards")
        public var carouselCards: [Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanels]
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(carouselCards: [Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanels], headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil) {
            self.carouselCards = carouselCards
            self.headline = headline
        }
    }
}
