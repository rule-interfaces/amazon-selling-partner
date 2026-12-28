import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumRegimenCarouselModule: Hashable, Sendable, JSON.Coded {
        @Named("carouselCards")
        public var carouselCards: [Amazon.SellingPartner.APlusContent.RegimenCarouselPanels]
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(carouselCards: [Amazon.SellingPartner.APlusContent.RegimenCarouselPanels], headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil) {
            self.carouselCards = carouselCards
            self.headline = headline
        }
    }
}
