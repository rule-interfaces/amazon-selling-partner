import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesAttributesResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoicesAttributes")
        public var invoicesAttributes: Amazon.`Selling Partner`.Invoices.InvoicesAttributes?

        public init(invoicesAttributes: Amazon.`Selling Partner`.Invoices.InvoicesAttributes? = nil) {
            self.invoicesAttributes = invoicesAttributes
        }
    }
}
