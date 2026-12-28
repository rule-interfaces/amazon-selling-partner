import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumNavigationCarouselModule: Hashable, Sendable, JSON.Coded {
        @Named("carouselCards")
        public var carouselCards: [Amazon.SellingPartner.APlusContent.NavigationCarouselPanels]

        public init(carouselCards: [Amazon.SellingPartner.APlusContent.NavigationCarouselPanels]) {
            self.carouselCards = carouselCards
        }
    }
}
