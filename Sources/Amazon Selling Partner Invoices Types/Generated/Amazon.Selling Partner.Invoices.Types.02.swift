import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoicesDocument")
        public var invoicesDocument: Amazon.`Selling Partner`.Invoices.InvoicesDocument?

        public init(invoicesDocument: Amazon.`Selling Partner`.Invoices.InvoicesDocument? = nil) {
            self.invoicesDocument = invoicesDocument
        }
    }
}
