import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelCustomization: Hashable, Sendable, JSON.Coded {
        @Named("CustomTextForLabel")
        public var customTextForLabel: String?
        @Named("StandardIdForLabel")
        public var standardIdForLabel: String?

        public init(customTextForLabel: String? = nil, standardIdForLabel: String? = nil) {
            self.customTextForLabel = customTextForLabel
            self.standardIdForLabel = standardIdForLabel
        }
    }
}
