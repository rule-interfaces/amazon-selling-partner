public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInboundEligibility {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemEligibilityPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview?
        public var errors: [Amazon.`Selling Partner`.FBAInboundEligibility.Error]?

        public init(payload: Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview? = nil, errors: [Amazon.`Selling Partner`.FBAInboundEligibility.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
