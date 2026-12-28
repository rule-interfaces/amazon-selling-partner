import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonRow: Hashable, Sendable, JSON.Coded {
        public var position: Int64?
        @Named("metricName")
        public var metricName: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("comparisonType")
        public var comparisonType: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("additionalInfo")
        public var additionalInfo: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("comparisonFields")
        public var comparisonFields: [Amazon.SellingPartner.APlusContent.ComparisonFields]?

        public init(
            position: Int64? = nil,
            metricName: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            comparisonType: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            additionalInfo: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            comparisonFields: [Amazon.SellingPartner.APlusContent.ComparisonFields]? = nil
        ) {
            self.position = position
            self.metricName = metricName
            self.comparisonType = comparisonType
            self.additionalInfo = additionalInfo
            self.comparisonFields = comparisonFields
        }
    }
}
