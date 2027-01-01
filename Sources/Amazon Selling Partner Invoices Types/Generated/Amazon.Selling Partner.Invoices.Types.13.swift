import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesDocument: Hashable, Sendable, JSON.Coded {
        @Named("invoicesDocumentId")
        public var invoicesDocumentId: String?
        @Named("invoicesDocumentUrl")
        public var invoicesDocumentUrl: String?

        public init(invoicesDocumentId: String? = nil, invoicesDocumentUrl: String? = nil) {
            self.invoicesDocumentId = invoicesDocumentId
            self.invoicesDocumentUrl = invoicesDocumentUrl
        }
    }
}
