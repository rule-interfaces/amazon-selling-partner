public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var invoice: Amazon.`Selling Partner`.Invoices.Invoice?

        public init(invoice: Amazon.`Selling Partner`.Invoices.Invoice? = nil) {
            self.invoice = invoice
        }
    }
}
