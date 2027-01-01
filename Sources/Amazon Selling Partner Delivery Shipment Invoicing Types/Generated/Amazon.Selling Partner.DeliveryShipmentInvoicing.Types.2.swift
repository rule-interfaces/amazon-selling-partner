public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Error]?

        public init(errors: [Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Error]? = nil) {
            self.errors = errors
        }
    }
}
