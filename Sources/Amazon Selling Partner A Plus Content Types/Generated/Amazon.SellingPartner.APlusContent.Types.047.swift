import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumImageCarouselModule: Hashable, Sendable, JSON.Coded {
        @Named("carouselCards")
        public var carouselCards: [Amazon.SellingPartner.APlusContent.ImageCarouselPanels]
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var footer: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            carouselCards: [Amazon.SellingPartner.APlusContent.ImageCarouselPanels],
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            footer: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.carouselCards = carouselCards
            self.headline = headline
            self.footer = footer
        }
    }
}
