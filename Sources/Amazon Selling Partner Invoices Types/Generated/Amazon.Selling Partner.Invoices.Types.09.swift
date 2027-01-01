import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovtInvoiceDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoiceDocument")
        public var invoiceDocument: Amazon.`Selling Partner`.Invoices.InvoiceDocument?

        public init(invoiceDocument: Amazon.`Selling Partner`.Invoices.InvoiceDocument? = nil) {
            self.invoiceDocument = invoiceDocument
        }
    }
}
