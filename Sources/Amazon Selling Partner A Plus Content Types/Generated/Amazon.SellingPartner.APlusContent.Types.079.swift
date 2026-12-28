import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("imagePanel")
        public var imagePanel: Amazon.SellingPartner.APlusContent.ImageCarouselPanel

        public init(imagePanel: Amazon.SellingPartner.APlusContent.ImageCarouselPanel) {
            self.imagePanel = imagePanel
        }
    }
}
