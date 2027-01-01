import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("imagePanel")
        public var imagePanel: Amazon.`Selling Partner`.APlusContent.ImageCarouselPanel

        public init(imagePanel: Amazon.`Selling Partner`.APlusContent.ImageCarouselPanel) {
            self.imagePanel = imagePanel
        }
    }
}
