import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageHotSpots: Hashable, Sendable, JSON.Coded {
        @Named("imageHotSpot")
        public var imageHotSpot: Amazon.SellingPartner.APlusContent.ImageHotSpot

        public init(imageHotSpot: Amazon.SellingPartner.APlusContent.ImageHotSpot) {
            self.imageHotSpot = imageHotSpot
        }
    }
}
