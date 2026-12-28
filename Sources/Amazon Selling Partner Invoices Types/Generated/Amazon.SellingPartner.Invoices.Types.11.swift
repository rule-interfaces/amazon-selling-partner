public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var invoice: Amazon.SellingPartner.Invoices.Invoice?

        public init(invoice: Amazon.SellingPartner.Invoices.Invoice? = nil) {
            self.invoice = invoice
        }
    }
}
