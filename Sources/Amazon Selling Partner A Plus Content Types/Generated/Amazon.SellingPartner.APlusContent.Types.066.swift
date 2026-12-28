import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageComponent: Hashable, Sendable, JSON.Coded {
        @Named("uploadDestinationId")
        public var uploadDestinationId: String
        @Named("imageCropSpecification")
        public var imageCropSpecification: Amazon.SellingPartner.APlusContent.ImageCropSpecification
        @Named("altText")
        public var altText: String

        public init(uploadDestinationId: String, imageCropSpecification: Amazon.SellingPartner.APlusContent.ImageCropSpecification, altText: String) {
            self.uploadDestinationId = uploadDestinationId
            self.imageCropSpecification = imageCropSpecification
            self.altText = altText
        }
    }
}
