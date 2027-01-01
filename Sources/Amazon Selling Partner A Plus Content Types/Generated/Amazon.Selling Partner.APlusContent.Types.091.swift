import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoImageCarouselPanels: Hashable, Sendable, JSON.Coded {
        @Named("videoCarouselPanel")
        public var videoCarouselPanel: Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanel

        public init(videoCarouselPanel: Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanel) {
            self.videoCarouselPanel = videoCarouselPanel
        }
    }
}
