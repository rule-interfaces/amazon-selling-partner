public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentDetail?
        public var errors: [Amazon.`Selling Partner`.ShipmentInvoicing.Error]?

        public init(payload: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentDetail? = nil, errors: [Amazon.`Selling Partner`.ShipmentInvoicing.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
