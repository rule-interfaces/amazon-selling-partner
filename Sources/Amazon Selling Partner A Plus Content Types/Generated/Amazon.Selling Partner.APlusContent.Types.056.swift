import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumTechSpecsModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("techSpecs")
        public var techSpecs: [Amazon.`Selling Partner`.APlusContent.TechSpecs]
        @Named("columnCount")
        public var columnCount: Int64?

        public init(headline: Amazon.`Selling Partner`.APlusContent.TextComponent, techSpecs: [Amazon.`Selling Partner`.APlusContent.TechSpecs], columnCount: Int64? = nil) {
            self.headline = headline
            self.techSpecs = techSpecs
            self.columnCount = columnCount
        }
    }
}
