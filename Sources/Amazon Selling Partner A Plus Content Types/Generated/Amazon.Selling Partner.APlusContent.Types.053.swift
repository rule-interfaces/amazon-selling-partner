import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumHotspotImageModule: Hashable, Sendable, JSON.Coded {
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        @Named("hotSpots")
        public var hotSpots: [Amazon.`Selling Partner`.APlusContent.ImageHotSpots]

        public init(desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent, hotSpots: [Amazon.`Selling Partner`.APlusContent.ImageHotSpots]) {
            self.desktopImage = desktopImage
            self.hotSpots = hotSpots
        }
    }
}
