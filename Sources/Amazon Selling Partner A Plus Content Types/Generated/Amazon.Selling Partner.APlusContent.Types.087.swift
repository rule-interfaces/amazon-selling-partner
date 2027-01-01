import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageTextHotSpots: Hashable, Sendable, JSON.Coded {
        @Named("imageTextHotSpot")
        public var imageTextHotSpot: Amazon.`Selling Partner`.APlusContent.ImageTextHotSpot

        public init(imageTextHotSpot: Amazon.`Selling Partner`.APlusContent.ImageTextHotSpot) {
            self.imageTextHotSpot = imageTextHotSpot
        }
    }
}
