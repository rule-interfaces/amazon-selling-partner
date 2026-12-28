public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.DeliveryShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.DeliveryShipmentInvoicing.Error]?

        public init(errors: [Amazon.SellingPartner.DeliveryShipmentInvoicing.Error]? = nil) {
            self.errors = errors
        }
    }
}
