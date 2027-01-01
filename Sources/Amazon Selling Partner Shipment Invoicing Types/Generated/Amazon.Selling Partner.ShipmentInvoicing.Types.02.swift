public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.ShipmentInvoicing.Error]?

        public init(errors: [Amazon.`Selling Partner`.ShipmentInvoicing.Error]? = nil) {
            self.errors = errors
        }
    }
}
