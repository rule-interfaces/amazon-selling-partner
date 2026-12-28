import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoImageCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("videoCarouselPanel")
        public var videoCarouselPanel: Amazon.SellingPartner.APlusContent.VideoImageCarouselPanel

        public init(videoCarouselPanel: Amazon.SellingPartner.APlusContent.VideoImageCarouselPanel) {
            self.videoCarouselPanel = videoCarouselPanel
        }
    }
}
