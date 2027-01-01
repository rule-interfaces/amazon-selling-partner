import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegimenCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("regimenPanel")
        public var regimenPanel: Amazon.`Selling Partner`.APlusContent.RegimenCarouselPanel

        public init(regimenPanel: Amazon.`Selling Partner`.APlusContent.RegimenCarouselPanel) {
            self.regimenPanel = regimenPanel
        }
    }
}
