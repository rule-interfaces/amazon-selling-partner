import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesResponse: Hashable, Sendable, JSON.Coded {
        public var invoices: [Amazon.SellingPartner.FinancesInvoices.InvoiceHeader]?
        @Named("numOfRecords")
        public var numOfRecords: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(invoices: [Amazon.SellingPartner.FinancesInvoices.InvoiceHeader]? = nil, numOfRecords: Int32? = nil, nextToken: String? = nil) {
            self.invoices = invoices
            self.numOfRecords = numOfRecords
            self.nextToken = nextToken
        }
    }
}
