public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Shipping.Shipment?
        public var errors: [Amazon.SellingPartner.Shipping.Error]?

        @inline(never)
        public init(payload: Amazon.SellingPartner.Shipping.Shipment? = nil, errors: [Amazon.SellingPartner.Shipping.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
