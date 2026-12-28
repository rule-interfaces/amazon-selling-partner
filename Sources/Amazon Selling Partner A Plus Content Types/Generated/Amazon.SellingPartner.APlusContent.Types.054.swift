import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumHotspotImageTextModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent
        @Named("hotSpots")
        public var hotSpots: [Amazon.SellingPartner.APlusContent.ImageTextHotSpots]
        @Named("mainDescription")
        public var mainDescription: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            headline: Amazon.SellingPartner.APlusContent.TextComponent,
            desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            hotSpots: [Amazon.SellingPartner.APlusContent.ImageTextHotSpots],
            mainDescription: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.headline = headline
            self.desktopImage = desktopImage
            self.hotSpots = hotSpots
            self.mainDescription = mainDescription
        }
    }
}
