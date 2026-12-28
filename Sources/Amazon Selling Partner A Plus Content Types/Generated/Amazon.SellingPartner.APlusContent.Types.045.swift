public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFourColumnImagesModule: Hashable, Sendable, JSON.Coded {
        public var columns: [Amazon.SellingPartner.APlusContent.ImageColumns]
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(columns: [Amazon.SellingPartner.APlusContent.ImageColumns], headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil) {
            self.columns = columns
            self.headline = headline
        }
    }
}
