import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NavigationCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("navigationPanel")
        public var navigationPanel: Amazon.SellingPartner.APlusContent.NavigationCarouselPanel

        public init(navigationPanel: Amazon.SellingPartner.APlusContent.NavigationCarouselPanel) {
            self.navigationPanel = navigationPanel
        }
    }
}
