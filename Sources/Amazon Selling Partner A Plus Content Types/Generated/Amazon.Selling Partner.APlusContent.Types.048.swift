import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumNavigationCarouselModule: Hashable, Sendable, JSON.Coded {
        @Named("carouselCards")
        public var carouselCards: [Amazon.`Selling Partner`.APlusContent.NavigationCarouselPanels]

        public init(carouselCards: [Amazon.`Selling Partner`.APlusContent.NavigationCarouselPanels]) {
            self.carouselCards = carouselCards
        }
    }
}
