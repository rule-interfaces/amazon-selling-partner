import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionFeeSnapshot: Hashable, Sendable, JSON.Coded {
        @Named("previewedFeeRates")
        public var previewedFeeRates: Amazon.`Selling Partner`.Promotions.PreviewedFeeRates?

        public init(previewedFeeRates: Amazon.`Selling Partner`.Promotions.PreviewedFeeRates? = nil) {
            self.previewedFeeRates = previewedFeeRates
        }
    }
}
