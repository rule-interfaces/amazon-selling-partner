import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionFeeSnapshot: Hashable, Sendable, JSON.Coded {
        @Named("previewedFeeRates")
        public var previewedFeeRates: Amazon.SellingPartner.Promotions.PreviewedFeeRates?

        public init(previewedFeeRates: Amazon.SellingPartner.Promotions.PreviewedFeeRates? = nil) {
            self.previewedFeeRates = previewedFeeRates
        }
    }
}
