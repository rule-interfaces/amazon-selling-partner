import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovtInvoiceDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoiceDocument")
        public var invoiceDocument: Amazon.SellingPartner.Invoices.InvoiceDocument?

        public init(invoiceDocument: Amazon.SellingPartner.Invoices.InvoiceDocument? = nil) {
            self.invoiceDocument = invoiceDocument
        }
    }
}
