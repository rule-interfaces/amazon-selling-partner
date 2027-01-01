import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageHotSpots: Hashable, Sendable, JSON.Coded {
        @Named("imageHotSpot")
        public var imageHotSpot: Amazon.`Selling Partner`.APlusContent.ImageHotSpot

        public init(imageHotSpot: Amazon.`Selling Partner`.APlusContent.ImageHotSpot) {
            self.imageHotSpot = imageHotSpot
        }
    }
}
