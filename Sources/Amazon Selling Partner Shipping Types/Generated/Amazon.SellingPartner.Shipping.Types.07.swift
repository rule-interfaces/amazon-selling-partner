public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.Shipping.Error]?

        public init(errors: [Amazon.SellingPartner.Shipping.Error]? = nil) {
            self.errors = errors
        }
    }
}
