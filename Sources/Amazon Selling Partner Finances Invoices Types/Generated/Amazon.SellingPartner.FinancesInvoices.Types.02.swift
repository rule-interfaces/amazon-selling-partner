import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoiceResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoiceHeader")
        public var invoiceHeader: Amazon.SellingPartner.FinancesInvoices.InvoiceHeader?
        @Named("invoiceItems")
        public var invoiceItems: [Amazon.SellingPartner.FinancesInvoices.InvoiceItem]?
        @Named("nextTokenForLineItems")
        public var nextTokenForLineItems: String?

        public init(
            invoiceHeader: Amazon.SellingPartner.FinancesInvoices.InvoiceHeader? = nil,
            invoiceItems: [Amazon.SellingPartner.FinancesInvoices.InvoiceItem]? = nil,
            nextTokenForLineItems: String? = nil
        ) {
            self.invoiceHeader = invoiceHeader
            self.invoiceItems = invoiceItems
            self.nextTokenForLineItems = nextTokenForLineItems
        }
    }
}
