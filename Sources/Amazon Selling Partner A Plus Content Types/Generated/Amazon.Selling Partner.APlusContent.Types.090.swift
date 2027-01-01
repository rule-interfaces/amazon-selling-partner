import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoComponent: Hashable, Sendable, JSON.Coded {
        @Named("videoMediaId")
        public var videoMediaId: String
        @Named("imageMediaId")
        public var imageMediaId: String
        @Named("imageCropSpecification")
        public var imageCropSpecification: Amazon.`Selling Partner`.APlusContent.ImageCropSpecification

        public init(videoMediaId: String, imageMediaId: String, imageCropSpecification: Amazon.`Selling Partner`.APlusContent.ImageCropSpecification) {
            self.videoMediaId = videoMediaId
            self.imageMediaId = imageMediaId
            self.imageCropSpecification = imageCropSpecification
        }
    }
}
