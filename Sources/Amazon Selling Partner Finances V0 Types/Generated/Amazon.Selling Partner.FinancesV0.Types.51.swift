import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotion: Hashable, Sendable, JSON.Coded {
        @Named("PromotionType")
        public var promotionType: String?
        @Named("PromotionId")
        public var promotionId: String?
        @Named("PromotionAmount")
        public var promotionAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(promotionType: String? = nil, promotionId: String? = nil, promotionAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil) {
            self.promotionType = promotionType
            self.promotionId = promotionId
            self.promotionAmount = promotionAmount
        }
    }
}
