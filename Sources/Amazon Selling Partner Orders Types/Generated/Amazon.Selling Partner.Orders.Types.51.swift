import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPromotionBreakdown: Hashable, Sendable, JSON.Coded {
        @Named("promotionId")
        public var promotionId: String?

        public init(promotionId: String? = nil) {
            self.promotionId = promotionId
        }
    }
}
