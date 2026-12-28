public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Shipping.PurchaseShipmentResult?
        public var errors: [Amazon.SellingPartner.Shipping.Error]?

        public init(payload: Amazon.SellingPartner.Shipping.PurchaseShipmentResult? = nil, errors: [Amazon.SellingPartner.Shipping.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
