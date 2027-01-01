import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelFormatOptionRequest: Hashable, Sendable, JSON.Coded {
        @Named("IncludePackingSlipWithLabel")
        public var includePackingSlipWithLabel: Bool?

        public init(includePackingSlipWithLabel: Bool? = nil) {
            self.includePackingSlipWithLabel = includePackingSlipWithLabel
        }
    }
}
