import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceDocument: Hashable, Sendable, JSON.Coded {
        @Named("invoiceDocumentUrl")
        public var invoiceDocumentUrl: String?

        public init(invoiceDocumentUrl: String? = nil) {
            self.invoiceDocumentUrl = invoiceDocumentUrl
        }
    }
}
