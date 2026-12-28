import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumHotspotImageModule: Hashable, Sendable, JSON.Coded {
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent
        @Named("hotSpots")
        public var hotSpots: [Amazon.SellingPartner.APlusContent.ImageHotSpots]

        public init(desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent, hotSpots: [Amazon.SellingPartner.APlusContent.ImageHotSpots]) {
            self.desktopImage = desktopImage
            self.hotSpots = hotSpots
        }
    }
}
