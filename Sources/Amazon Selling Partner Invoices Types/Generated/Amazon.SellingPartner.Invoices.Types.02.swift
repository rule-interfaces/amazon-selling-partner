import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoicesDocument")
        public var invoicesDocument: Amazon.SellingPartner.Invoices.InvoicesDocument?

        public init(invoicesDocument: Amazon.SellingPartner.Invoices.InvoicesDocument? = nil) {
            self.invoicesDocument = invoicesDocument
        }
    }
}
