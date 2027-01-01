public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMyFeesEstimateResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResult?
        public var errors: [Amazon.`Selling Partner`.ProductFees.Error]?

        public init(payload: Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResult? = nil, errors: [Amazon.`Selling Partner`.ProductFees.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
