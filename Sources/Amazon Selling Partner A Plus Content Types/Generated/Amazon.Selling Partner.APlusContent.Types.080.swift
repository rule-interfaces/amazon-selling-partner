import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NavigationCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("navigationPanel")
        public var navigationPanel: Amazon.`Selling Partner`.APlusContent.NavigationCarouselPanel

        public init(navigationPanel: Amazon.`Selling Partner`.APlusContent.NavigationCarouselPanel) {
            self.navigationPanel = navigationPanel
        }
    }
}
