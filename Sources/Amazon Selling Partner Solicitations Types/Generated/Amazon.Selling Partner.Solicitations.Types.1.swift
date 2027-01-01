public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductReviewAndSellerFeedbackSolicitationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.Solicitations.Error]?

        public init(errors: [Amazon.`Selling Partner`.Solicitations.Error]? = nil) {
            self.errors = errors
        }
    }
}
