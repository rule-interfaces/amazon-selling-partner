import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelSpecification: Hashable, Sendable, JSON.Coded {
        @Named("labelFormat")
        public var labelFormat: String
        @Named("labelStockSize")
        public var labelStockSize: String

        public init(labelFormat: String, labelStockSize: String) {
            self.labelFormat = labelFormat
            self.labelStockSize = labelStockSize
        }
    }
}
