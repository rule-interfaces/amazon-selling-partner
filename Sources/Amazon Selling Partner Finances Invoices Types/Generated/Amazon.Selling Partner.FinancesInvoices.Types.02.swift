import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoiceResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoiceHeader")
        public var invoiceHeader: Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader?
        @Named("invoiceItems")
        public var invoiceItems: [Amazon.`Selling Partner`.FinancesInvoices.InvoiceItem]?
        @Named("nextTokenForLineItems")
        public var nextTokenForLineItems: String?

        public init(
            invoiceHeader: Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader? = nil,
            invoiceItems: [Amazon.`Selling Partner`.FinancesInvoices.InvoiceItem]? = nil,
            nextTokenForLineItems: String? = nil
        ) {
            self.invoiceHeader = invoiceHeader
            self.invoiceItems = invoiceItems
            self.nextTokenForLineItems = nextTokenForLineItems
        }
    }
}
