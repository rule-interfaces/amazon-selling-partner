import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesAttributesResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoicesAttributes")
        public var invoicesAttributes: Amazon.SellingPartner.Invoices.InvoicesAttributes?

        public init(invoicesAttributes: Amazon.SellingPartner.Invoices.InvoicesAttributes? = nil) {
            self.invoicesAttributes = invoicesAttributes
        }
    }
}
