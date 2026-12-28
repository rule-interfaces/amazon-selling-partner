public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoiceStatusResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.ShipmentInvoicing.ShipmentInvoiceStatusResponse?
        public var errors: [Amazon.SellingPartner.ShipmentInvoicing.Error]?

        public init(payload: Amazon.SellingPartner.ShipmentInvoicing.ShipmentInvoiceStatusResponse? = nil, errors: [Amazon.SellingPartner.ShipmentInvoicing.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
