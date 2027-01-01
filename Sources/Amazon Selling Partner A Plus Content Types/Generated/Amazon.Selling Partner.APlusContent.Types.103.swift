import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonRow: Hashable, Sendable, JSON.Coded {
        public var position: Int64?
        @Named("metricName")
        public var metricName: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("comparisonType")
        public var comparisonType: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("additionalInfo")
        public var additionalInfo: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("comparisonFields")
        public var comparisonFields: [Amazon.`Selling Partner`.APlusContent.ComparisonFields]?

        public init(
            position: Int64? = nil,
            metricName: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            comparisonType: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            additionalInfo: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            comparisonFields: [Amazon.`Selling Partner`.APlusContent.ComparisonFields]? = nil
        ) {
            self.position = position
            self.metricName = metricName
            self.comparisonType = comparisonType
            self.additionalInfo = additionalInfo
            self.comparisonFields = comparisonFields
        }
    }
}
