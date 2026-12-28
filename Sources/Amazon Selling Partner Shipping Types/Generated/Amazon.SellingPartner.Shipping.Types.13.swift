public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTrackingInformationResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Shipping.TrackingInformation?
        public var errors: [Amazon.SellingPartner.Shipping.Error]?

        public init(payload: Amazon.SellingPartner.Shipping.TrackingInformation? = nil, errors: [Amazon.SellingPartner.Shipping.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
