import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegimenCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("regimenPanel")
        public var regimenPanel: Amazon.SellingPartner.APlusContent.RegimenCarouselPanel

        public init(regimenPanel: Amazon.SellingPartner.APlusContent.RegimenCarouselPanel) {
            self.regimenPanel = regimenPanel
        }
    }
}
