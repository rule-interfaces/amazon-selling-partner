public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.ShipmentInvoicing.Error]?

        public init(errors: [Amazon.SellingPartner.ShipmentInvoicing.Error]? = nil) {
            self.errors = errors
        }
    }
}
