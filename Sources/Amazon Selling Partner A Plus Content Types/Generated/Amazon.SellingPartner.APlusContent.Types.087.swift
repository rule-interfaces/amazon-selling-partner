import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageTextHotSpots: Hashable, Sendable, JSON.Coded {
        @Named("imageTextHotSpot")
        public var imageTextHotSpot: Amazon.SellingPartner.APlusContent.ImageTextHotSpot

        public init(imageTextHotSpot: Amazon.SellingPartner.APlusContent.ImageTextHotSpot) {
            self.imageTextHotSpot = imageTextHotSpot
        }
    }
}
