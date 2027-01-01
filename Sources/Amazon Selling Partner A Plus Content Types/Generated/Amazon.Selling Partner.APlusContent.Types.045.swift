public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFourColumnImagesModule: Hashable, Sendable, JSON.Coded {
        public var columns: [Amazon.`Selling Partner`.APlusContent.ImageColumns]
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(columns: [Amazon.`Selling Partner`.APlusContent.ImageColumns], headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil) {
            self.columns = columns
            self.headline = headline
        }
    }
}
