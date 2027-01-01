import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumHotspotImageTextModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        @Named("hotSpots")
        public var hotSpots: [Amazon.`Selling Partner`.APlusContent.ImageTextHotSpots]
        @Named("mainDescription")
        public var mainDescription: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent,
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            hotSpots: [Amazon.`Selling Partner`.APlusContent.ImageTextHotSpots],
            mainDescription: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.headline = headline
            self.desktopImage = desktopImage
            self.hotSpots = hotSpots
            self.mainDescription = mainDescription
        }
    }
}
