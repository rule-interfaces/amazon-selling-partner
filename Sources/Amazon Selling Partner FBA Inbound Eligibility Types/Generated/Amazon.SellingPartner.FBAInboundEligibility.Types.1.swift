public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FBAInboundEligibility {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemEligibilityPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FBAInboundEligibility.ItemEligibilityPreview?
        public var errors: [Amazon.SellingPartner.FBAInboundEligibility.Error]?

        public init(payload: Amazon.SellingPartner.FBAInboundEligibility.ItemEligibilityPreview? = nil, errors: [Amazon.SellingPartner.FBAInboundEligibility.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
