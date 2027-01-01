import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotion: Hashable, Sendable, JSON.Coded {
        @Named("promotionId")
        public var promotionId: String?
        @Named("promotionType")
        public var promotionType: String?
        @Named("promotionDescription")
        public var promotionDescription: String?
        @Named("promotionDetails")
        public var promotionDetails: Amazon.`Selling Partner`.Finances.PromotionDetails?

        public init(promotionId: String? = nil, promotionType: String? = nil, promotionDescription: String? = nil, promotionDetails: Amazon.`Selling Partner`.Finances.PromotionDetails? = nil) {
            self.promotionId = promotionId
            self.promotionType = promotionType
            self.promotionDescription = promotionDescription
            self.promotionDetails = promotionDetails
        }
    }
}
