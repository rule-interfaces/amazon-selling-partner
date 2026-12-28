import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumTechSpecsModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("techSpecs")
        public var techSpecs: [Amazon.SellingPartner.APlusContent.TechSpecs]
        @Named("columnCount")
        public var columnCount: Int64?

        public init(headline: Amazon.SellingPartner.APlusContent.TextComponent, techSpecs: [Amazon.SellingPartner.APlusContent.TechSpecs], columnCount: Int64? = nil) {
            self.headline = headline
            self.techSpecs = techSpecs
            self.columnCount = columnCount
        }
    }
}
