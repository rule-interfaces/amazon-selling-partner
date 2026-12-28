public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMyFeesEstimateResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.ProductFees.GetMyFeesEstimateResult?
        public var errors: [Amazon.SellingPartner.ProductFees.Error]?

        public init(payload: Amazon.SellingPartner.ProductFees.GetMyFeesEstimateResult? = nil, errors: [Amazon.SellingPartner.ProductFees.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
