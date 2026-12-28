import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesResponse: Hashable, Sendable, JSON.Coded {
        public var invoices: [Amazon.SellingPartner.Invoices.Invoice]?
        @Named("nextToken")
        public var nextToken: String?

        public init(invoices: [Amazon.SellingPartner.Invoices.Invoice]? = nil, nextToken: String? = nil) {
            self.invoices = invoices
            self.nextToken = nextToken
        }
    }
}
