public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoiceStatusResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusResponse?
        public var errors: [Amazon.`Selling Partner`.ShipmentInvoicing.Error]?

        public init(payload: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusResponse? = nil, errors: [Amazon.`Selling Partner`.ShipmentInvoicing.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
