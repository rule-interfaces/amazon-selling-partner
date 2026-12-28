public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductReviewAndSellerFeedbackSolicitationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.Solicitations.Error]?

        public init(errors: [Amazon.SellingPartner.Solicitations.Error]? = nil) {
            self.errors = errors
        }
    }
}
